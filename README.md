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
wired up in one place and every other class depends on abstractions. The onboarding-vs-
attendance decision is driven by a parent bloc, `LocationAccessCubit`: a root-level
`AppGate` widget watches its state and builds the correct screen directly (no router
involved), so the decision lives in one place rather than being scattered across screens.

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
│           ├── screens/        # OnboardingLocationScreen, AttendanceScreen
│           └── widgets/        # AppGate, MapPreview, DistanceRing, RangeStatusBadge, MarkAttendanceCard, ...
├── shared/widgets/            # Cross-feature reusable widgets
└── main.dart                  # DI bootstrap + app entrypoint
```

### Main BLoC / Cubit Components

- **`LocationAccessCubit`** (`presentation/cubit/`) — a `@lazySingleton` shared across the
  whole app. Checks and requests precise-location permission, exposes `LocationAccess`
  state, and re-checks on every `AppLifecycleState.resumed` so revoking permission from OS
  Settings while backgrounded is detected. Drives `AppGate`'s page selection between the
  onboarding and attendance screens.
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

This project was built with [Claude Code](https://claude.com/claude-code) as an active
development assistant, starting from a single comprehensive prompt describing the
geo-fenced attendance system and a UI reference screenshot, then continuing through
architecture, implementation, debugging, review, and documentation. Generative AI was used
throughout for: understanding and breaking down the requirements; scaffolding the initial
Flutter project structure; planning the Clean Architecture layers and BLoC/Cubit
responsibilities; implementing the geofencing and location-tracking flows; handling
location permissions and their edge cases; building the office location setup/edit flow
and its password protection; implementing and refining the UI against the reference
screenshot; reviewing and improving the implementation; generating Git commit messages;
and writing this documentation.

### AI Skills Used

- Requirements analysis and task breakdown
- Flutter/Dart development
- BLoC/Cubit architecture
- UI implementation
- Location/geofencing implementation
- Permission and edge-case handling
- Code generation
- Code refactoring
- Debugging
- Code review
- Testing assistance
- Git commit message generation
- Technical documentation

### Essential Prompts

A small set of representative prompts, rephrased from the actual development workflow:

**1. Requirements & Implementation Planning**

> Analyze the geo-fenced attendance requirements and UI reference. Break the requirements
> into clear implementation tasks, identify the main user flows and edge cases, and
> propose an implementation plan — ordered by architectural layer, with a verification
> step per task — before making any code changes.

**2. Project Architecture**

> Design the Clean Architecture layers for the attendance feature: domain entities and
> repository interfaces, data-layer implementations, and the BLoC/Cubit responsible for
> each piece of presentation state. Keep the domain layer free of Flutter/service
> dependencies and scope the implementation appropriately for the assessment.

**3. Geo-Fencing & Attendance Logic**

> Implement the attendance location-validation flow using the configured office location
> and a 50-meter radius. Continuously track the user's distance from the office and only
> allow attendance to be marked when the radius, the time window, and the not-already-
> marked condition are all satisfied — re-validated independently of what the UI displays.

**4. Location Permission & Edge Cases**

> Implement location and permission handling covering precise-location requirements,
> denied permissions, disabled location services, and unavailable position data. The
> application should fail safely and never enable attendance when the user's location
> can't be reliably determined.

**5. Office Location Authorization**

> Implement the office location edit flow so an already-configured location can't be
> changed directly — require password verification first. Keep the authorization
> intentionally hardcoded, since real authentication is out of scope for this assessment.

**6. UI & Code Review**

> Review the attendance screen against the UI reference and the requirements. Identify
> inconsistencies, missing states, and usability issues, then propose focused fixes
> without introducing unnecessary complexity.

### AI-Assisted Git Workflow

AI was used to help draft concise, meaningful Git commit messages based on the actual
changes in each step, which kept the project history organized and each change easy to
understand on its own. This repository's history follows the **Conventional Commits**
convention (`type(scope): description`, using `feat`, `fix`, `chore`, `test`, `style`,
`docs`, `perf`), which reflects the convention actually used — for example:

```text
feat(attendance): show distance in km beyond 1000m, keep text inside the ring
fix(attendance): map camera doesn't follow office location after editing
test(attendance): add AttendanceBloc tests covering all block reasons and the edit-password flow
```

### Developer Responsibility

Generative AI was used as a development assistant for planning, implementation,
debugging, review, and documentation — not as an autonomous replacement for engineering
decisions. AI-generated suggestions and code were reviewed, adapted, tested, and validated
throughout development, with final implementation decisions made by the developer.

## How to Run

### Prebuilt APK (Android)

A prebuilt debug APK is available for quick installation without building from source:
[Download from Google Drive](https://drive.google.com/drive/folders/1Ul9d_QLKuiTOwWvILY838p4D_zirM0r4?usp=share_link).
You'll need to allow installs from unknown sources on the device. See the debug-bypass
callout below — it applies to this build as well.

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

> **⚠️ Debug bypass flag — check this before testing check-in behavior:**
> [`AppConstants.debugBypassAttendanceRules`](lib/core/constants/app_constants.dart) is
> set to **`true`** in this checkout. While it's `true` (and only in debug builds —
> it's a no-op otherwise, gated by `kDebugMode`), the 09:00–10:30 check-in window is
> lifted and the radius is widened from 50m to 200m, so you can reach the "Mark
> Attendance" flow without being physically near the office or inside the real time
> window. Set it to `false` to exercise the actual 50m/09:00–10:30 business rules.

### Running tests

```bash
flutter analyze
flutter test
```

No additional setup is required — repository tests run against an in-memory Drift
database, and bloc/widget tests use `bloc_test`/`mocktail` fakes rather than real
services. **Note:** with `debugBypassAttendanceRules = true` (see above), 2 tests that
assert real window/radius behavior (`outsideWindow`, `outOfRange`) will fail, since
`kDebugMode` is also true under `flutter test` — set the flag to `false` for a clean run.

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

- **Editing the office location was not part of the original requirements** — it was added
  beyond scope so the office location isn't permanently locked in after the first set,
  which makes the app practically usable and testable. Since real authentication is out of
  scope for this assessment, editing is gated behind a hardcoded demo password instead:
  `admin123` (`AppConstants.officeEditPassword`), validated locally with no backing auth
  system.
- There's no attendance history screen; `AttendanceRecord` is persisted only to power the
  "already marked today" guard.
- The attendance radius (50m) and time window (09:00–10:30) are fixed constants, not
  user-configurable.
- `AppConstants.debugBypassAttendanceRules` is `true` in this checkout — see the callout
  under [How to Run](#how-to-run) for what it does and why it matters for testing.
