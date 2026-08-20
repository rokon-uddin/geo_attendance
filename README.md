# Geo Attendance

A single-office, geofenced attendance app built with Flutter. A user sets the office
location once from their current GPS position; afterward, the app tracks live distance to
that office and only allows "Mark Attendance" when the user is physically within range
during a fixed daily time window. It's designed to demonstrate a realistic, production-shaped
implementation of a location-verification workflow rather than a toy geolocation demo.

**Key functionality:**

- Permission-gated onboarding — the app blocks all use until precise location access is
  granted, and re-checks on every app resume in case access is revoked from OS Settings.
- Set/edit the office location from the device's live GPS fix; editing is gated behind an
  authorization password.
- A live-updating map preview (OpenStreetMap tiles) showing the office pin and the user's
  current position, including an edge-of-map arrow when the live position is off-screen.
- A distance ring that shows real-time distance to the office (formatted in km once it
  exceeds 1000m) and whether the user is in range.
- Time-windowed, radius-gated check-in with server-side re-validation (the domain layer
  re-checks radius/window/already-marked independently of what the UI displays, so a stale
  UI state can't produce an invalid check-in) and a same-day duplicate-check-in guard
  enforced atomically at the database layer.
- Haptic feedback for range transitions and a system sound on successful check-in.
- A debug-only flag to bypass the time window and widen the radius, for local QA without
  needing to be physically at the office during business hours.

**Platform/framework:** Flutter (Dart), targeting iOS and Android.

## Project Structure / Architectural Approach

The app follows **Clean Architecture**, layered per feature (`domain` → `data` →
`presentation`), with **BLoC/Cubit** for state management. The `domain` layer has no
Flutter or third-party-service dependencies — it defines entities, repository
*interfaces*, and use cases in plain Dart. The `data` layer implements those interfaces
against real services (Drift for local SQL persistence, `geolocator` for device location),
translating between DTO-ish models and domain entities. The `presentation` layer depends
only on `domain`, never directly on `data`, and communicates exclusively through
use cases and repository interfaces. Errors cross layer boundaries as `fpdart`'s
`Either<Failure, T>` rather than exceptions, so failure handling is explicit and typed at
every call site instead of relying on uncaught throws.

Dependency injection is handled by `get_it` + `injectable` (`@injectable`/`@lazySingleton`
annotations, code-generated into `injection.config.dart`), so concrete implementations are
wired up in one place and every other class depends on abstractions. Navigation uses
`go_router` with a `redirect` callback driven by `LocationAccessCubit`'s state, so the
onboarding-vs-attendance routing decision lives in one place rather than being scattered
across screens.

**Data flow:** a widget dispatches an event to `AttendanceBloc` → the bloc calls a domain
use case → the use case calls one or more repository interfaces → the repository
implementation calls a data source (Drift database or the `geolocator` platform channel) →
the result flows back as `Either<Failure, T>` → the bloc emits a new `AttendanceState` →
`BlocBuilder`/`BlocConsumer` rebuild the UI. Live position updates flow continuously through
a `Stream<Either<Failure, LocationFix>>` from `LocationRepository.watchPosition()`, which
the bloc listens to and folds into state on every fix.

### Project Structure

```text
lib/
├── core/
│   ├── constants/            # AppConstants: radius, time window, debug bypass flag
│   ├── database/             # Drift AppDatabase + table definitions
│   ├── di/                   # get_it + injectable setup (injection.dart, register_module.dart)
│   ├── errors/                # Failure (freezed union) and Exception types
│   ├── router/                # GoRouter config + permission-gate redirect
│   ├── theme/                  # AppColors, AppTheme (Material 3 ColorScheme, button theming)
│   ├── usecases/               # Shared UseCase<Type, Params> contract
│   └── utils/                  # Clock (testable "now"), attendance window check, geo distance extension
├── features/
│   └── attendance/
│       ├── domain/
│       │   ├── entities/       # LocationFix, LocationAccess, OfficeLocation, AttendanceRecord
│       │   ├── repositories/   # LocationRepository, OfficeLocationRepository, AttendanceRepository (interfaces)
│       │   └── usecases/       # MarkAttendance, SetOfficeLocation, VerifyOfficePassword, etc.
│       ├── data/
│       │   ├── models/         # freezed DTOs with toEntity()/fromEntity()
│       │   ├── datasources/    # GeolocatorLocationDataSource, Drift-backed local datasources
│       │   └── repositories/   # Repository interface implementations
│       └── presentation/
│           ├── bloc/           # AttendanceBloc, AttendanceEvent, AttendanceState, AttendanceBlockReason
│           ├── cubit/          # LocationAccessCubit — app-wide permission gate
│           ├── pages/          # OnboardingLocationPage, AttendancePage
│           └── widgets/        # MapPreview, DistanceRing, RangeStatusBadge, MarkAttendanceCard, ...
├── shared/widgets/            # Cross-feature reusable widgets
└── main.dart                  # DI bootstrap + app entrypoint
```

### Main BLoC / Cubit Components

- **`LocationAccessCubit`** (`presentation/cubit/`) — a `@lazySingleton` shared across the
  whole app. Checks and requests precise-location permission, exposes `LocationAccess`
  state, and re-checks on every `AppLifecycleState.resumed` so revoking permission from OS
  Settings while backgrounded is detected. Drives `AppRouter`'s redirect between the
  onboarding and attendance routes.
- **`AttendanceBloc`** (`presentation/bloc/`) — the main screen's state machine. On start,
  loads the persisted office location and today's attendance record, then subscribes to the
  live position stream. Recomputes an `AttendanceBlockReason` (`officeLocationNotSet`,
  `positionUnavailable`, `outsideWindow`, `outOfRange`, `alreadyMarked`, `none`) after every
  relevant state change, which the UI uses to show one specific, correct reason for why
  check-in is or isn't available — rather than a generic in-range/out-of-range binary.
  Handles the set/edit-office-location flow (password-gated) and the mark-attendance flow.

**Notable domain/data classes:**

- `MarkAttendance` (usecase) — re-validates office-set, time-window, not-already-marked, and
  radius against a fresh position fix before writing, independent of what the bloc's own
  (UI-facing) checks already computed — defense in depth against a stale disabled-button
  state.
- `AttendanceLocalDataSourceImpl.markAttendance()` wraps its "check for an existing today
  record, then insert" sequence in a single Drift transaction, closing a race where two
  concurrent calls could both pass the "not yet marked" check.
- `GeolocatorLocationDataSource.mapToLocationAccess()` — a standalone pure function mapping
  raw geolocator permission/accuracy state into the app's `LocationAccess` enum, kept
  separate from the platform-channel calls specifically so it's unit-testable.

## Generative AI Usage

This project was built with [Claude Code](https://claude.com/claude-code) (Anthropic's
agentic CLI, using Claude models) as an active collaborator throughout development — from
initial scaffolding through iterative feature work, bug fixes, and this documentation. The
sections below describe how, honestly and specifically to what this repository's history
actually shows.

### AI-assisted project creation

The project's Clean Architecture folder structure (`domain`/`data`/`presentation` per
feature, `core/` for cross-cutting concerns), dependency injection setup (`get_it` +
`injectable`), and initial BLoC/Cubit scaffolding were established with AI assistance from
the very first commit and carried consistently through every feature added afterward.
Boilerplate — repository interface/implementation pairs, freezed entity and state classes,
usecase classes following the `UseCase<Type, Params>` contract — was generated following
that established pattern rather than written ad hoc per feature.

### Requirements documentation

Before implementation began, the requirements were worked into a design document
(`docs/plans/2026-08-20-attendance-design.md`) covering user stories and explicit scope
cuts, followed by a task-by-task implementation plan
(`docs/plans/2026-08-20-attendance-plan.md`) breaking the work into small, independently
verifiable tasks ordered by architectural layer (domain → data → presentation → tests →
integration), each with its own verification step. Both documents are committed to this
repository. The plan wasn't followed blindly — it contains several addenda documenting
issues found during review of earlier tasks and how later tasks were adjusted to fix them
(for example, closing a TOCTOU race in the attendance-marking transaction, and wrapping a
dead-code exception-handling path with an actual test).

### Development and implementation

AI assistance covered, and was reviewed/tested by the developer at each step:

- **Code generation** — freezed entities/state classes, `injectable` DI registration,
  Drift table/database boilerplate.
- **Debugging** — root-cause investigation for concrete bugs, including: a premature
  permission dialog caused by conflating a silent background permission check with an
  explicit user-initiated request; a `flutter_map` `MapController` crash caused by calling
  `.move()` before the map's first render on a specific state transition (found via manual
  on-device/simulator testing, then fixed and covered with a regression test); and
  `flutter_map`'s keyboard-panning being a separate mechanism from its gesture-interaction
  flags, invisible on a touch-only device but reproducible in the iOS Simulator.
- **UI implementation** — the adaptive non-scrollable attendance layout, distance
  formatting/unit switching, and iterative visual polish (button shapes/heights, color
  theme, dashed borders) driven by direct feedback against running builds.
- **Test generation** — repository tests against an in-memory Drift database (including a
  forced-failure case), bloc/cubit tests with `bloc_test`/`mocktail`, pure-function tests,
  and widget tests.
- **Documentation** — this README, and the design/plan documents referenced above.

### AI Skills Used

- Flutter and Dart development
- BLoC/Cubit state management
- Clean/Layered Architecture
- Dependency injection (`get_it` / `injectable`)
- Local persistence design (Drift)
- UI implementation and responsive/adaptive layout
- Requirements analysis and task breakdown
- Code generation (freezed, injectable, Drift)
- Systematic debugging, including root-cause verification on a real device/simulator
- Test generation (unit, BLoC, widget)
- Git workflow and commit message generation
- Technical documentation / README generation

### Git Commit Messages

This repository's commit history (56 commits) follows the **Conventional Commits**
convention: `type(scope): description`, using `feat`, `fix`, `chore`, `test`, `style`,
`docs`, and `perf`, most scoped to `(attendance)`. AI assistance was used to draft commit
messages from the actual staged diff — summarizing the change and, where the reasoning
wasn't obvious from the diff alone, the *why* behind it — which the developer then reviewed
before committing. Representative examples actually present in this repository's history:

```text
feat(attendance): show distance in km beyond 1000m, keep text inside the ring
fix(attendance): map camera doesn't follow office location after editing
test(attendance): add AttendanceBloc tests covering all block reasons and the edit-password flow
docs: add attendance feature design and implementation plan
```

### Essential Prompts

The prompts below are representative of the actual development workflow used to build this
project — not verbatim transcripts, but illustrative of how each stage was driven.

```text
Prompt:
"I want a single-office geofenced attendance app: onboarding requires precise
location, an admin sets the office location once (editable via password),
and the main screen shows live distance and gates Mark Attendance on a 50m
radius and a fixed time window. Help me turn this into a design and a
task-by-task implementation plan."

Purpose:
Used at the start of the project to convert requirements into a structured
design document and an ordered, independently-verifiable implementation
plan (domain -> data -> presentation -> tests).
```

```text
Prompt:
"Implement Task 14 from the plan: AttendanceBloc, wiring the office-location,
live-position, and mark-attendance flows together, matching the event/state
types already added in the previous task."

Purpose:
Used repeatedly to execute the implementation plan task-by-task, keeping
each change reviewable and verified (flutter analyze + flutter test) before
moving to the next.
```

```text
Prompt:
"When not locked I think there should not be lock icon on top of mark
attendance button."

Purpose:
A real UX bug report from manual testing, used to drive a targeted fix
(the icon ignored the canMark flag) plus a regression test locking in the
three distinct icon states.
```

```text
Prompt:
"On real device map is not scrollable but in iOS simulator I am able to
scroll the map using arrow key which it should not be."

Purpose:
Used to investigate a real device-vs-simulator behavior discrepancy;
led to discovering flutter_map's keyboard panning is a separate
mechanism from its gesture-interaction flags, and disabling it explicitly.
```

```text
Prompt:
"Add two different haptic feedbacks when in/out of range and one for
successfully checking in. The Attendance screen should not be scrollable;
for smaller screens the ring and spacing should shrink but not the map or
button heights."

Purpose:
Used for a multi-part feature request combining new behavior (haptics)
with a layout constraint (adaptive sizing without scrolling), requiring
a short design check-in before implementation.
```

```text
Prompt:
"Add repository tests against an in-memory Drift database, including a
forced-failure case for the CacheFailure path that's currently dead code."

Purpose:
Used to close a gap where a `catch` clause for storage failures was never
actually exercised — resulted in a test that induces a real SQLite
failure (dropping a table) rather than mocking one.
```

```text
Prompt:
"Inspect the entire Flutter project and update the root README.md so it
serves as professional, assessment-ready documentation, accurately
reflecting the actual architecture, dependencies, and AI usage — without
inventing anything not present in the project."

Purpose:
Used to generate this document, grounded in an inspection of pubspec.yaml,
the lib/ and test/ trees, git history, and the assets folder.
```

All AI-generated output — code, tests, and this document — was reviewed, run, and (for
runtime behavior) manually verified against a real device or simulator by the developer
before being committed.

## How to Run

### Prerequisites

- Flutter SDK compatible with Dart `^3.13.0` (developed and verified against Flutter 3.47.0
  stable).
- **iOS:** Xcode with an iOS Simulator installed. Dependencies resolve via Swift Package
  Manager — no CocoaPods setup required.
- **Android:** Android Studio with an Android SDK and an emulator (AVD) configured. The
  project uses Flutter's default SDK versions (no custom `minSdk`/`targetSdk` overrides).
- No API keys or `.env` configuration are required — the map preview uses public
  OpenStreetMap tiles, and location comes from the device/simulator's own location
  services.

### Clone the repository

```bash
git clone git@github.com:rokon-uddin/geo_attendance.git
cd geo_attendance
```

### Install dependencies

```bash
flutter pub get
```

Generated code (`.freezed.dart`, `.g.dart`, `injection.config.dart`) is committed, so this
is sufficient for a first run — no `build_runner` step is required. If you modify an
entity, model, or any `@injectable`/`@freezed`-annotated class, regenerate with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Running the application

**VS Code:** open the project folder — it will prompt to install the recommended
Dart/Flutter extensions if they're missing (`.vscode/extensions.json`). Select a target
device from the status bar, then press **F5** (a debug/profile/release launch
configuration is included at `.vscode/launch.json`).

**Android Studio:** open the project folder; the Flutter plugin detects it automatically. A
shared **main.dart** run configuration is included
(`.idea/runConfigurations/main_dart.xml`) — pick a device from the toolbar and press Run.

**Command line:**

```bash
flutter emulators --launch <emulator_id>   # or open Simulator.app on macOS
flutter run
```

**iOS physical devices only:** open `ios/Runner.xcworkspace` in Xcode once and, under
*Runner → Signing & Capabilities*, switch the Team to your own Apple ID/Developer account —
the committed team ID belongs to this project's original author's account and won't match
yours. The Simulator needs no signing setup.

On first launch, grant **precise** location access when prompted (enable "Precise Location"
in Settings if the OS only offers approximate access) to get past onboarding.

### Running tests

```bash
flutter analyze
flutter test
```

No additional setup is required — repository tests run against an in-memory Drift
database, and bloc/widget tests use `bloc_test`/`mocktail` fakes rather than real
services.

## Screenshots

### Application Demo

![Application demo](assets/recording.gif)

### App Flow

| Onboarding | Office not set | In range | Checked in |
|---|---|---|---|
| ![Onboarding — precise location request](assets/screenshot_1.png) | ![Attendance screen before an office location is set](assets/screenshot_2.png) | ![In range and ready to check in](assets/screenshot_3.png) | ![After marking attendance](assets/screenshot_4.png) |

## Known Limitations / Design Notes

These are deliberate scope decisions, documented in `docs/plans/2026-08-20-attendance-design.md`,
not oversights:

- The office-edit password is a hardcoded app constant (`AppConstants.officeEditPassword`),
  validated locally — there's no real authentication system, by design, for this
  assessment's scope.
- There's no attendance history screen; `AttendanceRecord` is persisted only to power the
  "already marked today" guard.
- The attendance radius (50m) and time window (09:00–10:30) are fixed constants, not
  user-configurable.
- `AppConstants.debugBypassAttendanceRules` (default `true` in this checkout) widens the
  radius and lifts the time window for local testing. It's a no-op outside debug builds
  (gated by `kDebugMode`) regardless of its value, but note it also affects `flutter test`
  results — flip it to `false` to run the suite against the real business rules.
