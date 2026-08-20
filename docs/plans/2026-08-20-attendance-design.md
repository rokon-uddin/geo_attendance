# Geo-Fenced Attendance Design

## Overview
A single-office geofenced attendance app. On first launch the user must grant precise
location before doing anything else. An admin sets the office location once (locked
afterward, editable only via a hardcoded password). The Attendance screen shows live
distance to the office and enables "Mark Attendance" only when within 50m, during a
fixed daily window (09:00–10:30).

## User Stories
- As a first-time user, I'm guided through granting precise location before I can use the app.
- As a user, I can set the office location once from my current position.
- As an authorized user, I can change the office location by entering a password.
- As a user, I can see my live distance to the office and know exactly why I can/can't mark attendance.
- As a user, I can mark attendance once I'm in range, and it's recorded so I can't double-mark.

## Scope Cuts (replacing the existing `office_location` scaffold)
- Drop `Department` entity and multi-location CRUD entirely — this app has exactly one
  office location, not a list.
- Drop `office_location_with_department.dart`, `department_repository*`,
  `department_local_datasource*`, and the list/detail pages.
- No login/auth system — the edit password is a hardcoded app constant, validated locally.
- No attendance history screen — persisting `AttendanceRecord` only powers the
  "already marked today" guard, not a history UI.
- Attendance radius (50m) and time window (09:00–10:30) are fixed `AppConstants`, not
  user-configurable — the spec treats them as fixed business rules, same as the password.

## Clean Architecture

Replaces `lib/features/office_location/` with `lib/features/attendance/`.

### Domain Layer
- **Entities:**
  - `LocationFix` (latitude, longitude, accuracyMeters, timestamp) — decouples domain
    from geolocator's `Position` type.
  - `LocationAccess` enum: `preciseGranted, impreciseOnly, denied, deniedForever, serviceDisabled`.
  - `OfficeLocation` (latitude, longitude, setAt) — singleton, no id/radius field.
  - `AttendanceRecord` (id, checkedInAt, latitude, longitude, distanceMeters).
- **Repository interfaces:**
  - `LocationRepository`: `checkAccess()`, `requestAccess()`, `watchPosition()` (Stream),
    `openAppSettings()`.
  - `OfficeLocationRepository`: `getOfficeLocation()`, `saveOfficeLocation()`.
  - `AttendanceRepository`: `getTodayRecord()`, `markAttendance()`.
- **UseCases:**
  - `CheckLocationAccess`, `RequestLocationAccess`
  - `GetOfficeLocation`, `SetOfficeLocation`
  - `VerifyOfficePassword` — single source of truth for the hardcoded password
  - `GetTodayAttendance`
  - `MarkAttendance` — re-validates radius/time-window/not-already-marked server-side
    (defense in depth, not just a UI-disabled button)

### Data Layer
- **DataSources:**
  - `GeolocatorLocationDataSource` — wraps `Geolocator`: permission + precise-accuracy
    checks, position stream. The raw-status → `LocationAccess` mapping is a pure
    function so it's unit-testable without the real platform API.
  - `OfficeLocationLocalDataSource` — Drift, single-row table.
  - `AttendanceLocalDataSource` — Drift, append-only table.
- **Repository implementations** of the three interfaces above.

### Presentation Layer
- **State management:** BLoC
  - `LocationAccessCubit` — app-wide permission gate state, drives GoRouter redirects.
  - `AttendanceBloc` — screen state: office location + live distance + time window +
    mark-attendance flow.
- **Pages:** `OnboardingLocationPage` (`/onboarding`), `AttendancePage` (`/attendance`).
- **Widgets:** `MapPreview`, `DistanceRing` (custom-painted arc), `RangeStatusBadge`,
  `MarkAttendanceCard`, `EditOfficeLocationDialog`.

New `AppConstants`: `attendanceRadiusMeters = 50`, `officeEditPassword`,
`attendanceWindowStart` / `attendanceWindowEnd`.

## Data Flow

**Permission gate (app-wide):** On launch, `LocationAccessCubit.checkAccess()` runs.
`GoRouter`'s `redirect` callback (bound to the cubit via a stream-to-listenable adapter)
sends anything but `preciseGranted` to `/onboarding`, and `preciseGranted` to
`/attendance`. The onboarding page's "Enable Precise Location" button calls
`requestAccess()`; any non-granted result shows a Settings/Cancel alert. Because the
redirect re-evaluates on every app start, "launch again → show the same setup flow"
falls out naturally.

**Set/Edit office location:** `AttendanceBloc.setOfficeLocation()` takes a one-shot
`LocationFix`, runs `SetOfficeLocation`, persists it, and flips the UI button to "Edit
Office Location" purely based on `officeLocation != null`. Editing opens a password
dialog first; on submit, `VerifyOfficePassword` checks against the hardcoded constant.
Wrong password emits a transient error and does **not** touch storage; correct password
re-runs the same capture-and-save path.

**Live distance:** once an office location exists, `AttendanceBloc` subscribes to
`watchPosition()` (`distanceFilter: 1`), computing Haversine distance per fix (reusing
the existing `GeoDistance` extension in `core/utils/extensions.dart`). It derives
`inRange` (≤50m), `withinWindow` (09:00–10:30), and a combined `canMarkAttendance` flag
plus a specific human-readable reason for whichever condition is currently blocking it.

**Mark attendance:** guarded client-side by `canMarkAttendance`, but `MarkAttendance`
re-validates radius/window/not-already-marked at the usecase layer before writing the
`AttendanceRecord` and flipping the card to a checked-in confirmation.

## UI/UX Design

**Onboarding screen** (`/onboarding`): centered icon + headline, body text explaining
why precise location is needed, primary button "Enable Precise Location." On
denial/imprecise/service-disabled, an `AlertDialog` explains the specific problem with
**Go to Settings** (`Geolocator.openAppSettings()` / `openLocationSettings()`) and
**Cancel**.

**Attendance screen** (`/attendance`), matching the reference screenshot top to bottom:
- `AppBar`: back chevron + "Attendance" title.
- **Step 1 card**: "STEP 1: OFFICE CONTEXT" label + status dot (blue = pending, green =
  configured), `MapPreview` (flutter_map thumbnail, non-interactive, centered on office
  coords once set, gray placeholder before), floating coordinate chip overlay, helper
  text, Set/Edit button (icon flips between `add` and `edit`).
- **Distance ring**: custom-painted circular arc (red when out of range, green when in
  range) with distance text + "AWAY"/"HERE" subtext centered inside.
- **Status badge**: pill ("OUT OF RANGE" red / "IN RANGE" green) + one-line guidance
  text specific to the actual blocking condition (permission issue, no office set, out
  of range, or outside the time window each get distinct copy).
- **Mark Attendance card**: dashed border, lock icon when disabled → check icon once
  marked, button (disabled gray / enabled blue / loading spinner / success green
  "Checked in ✓"), subtitle showing the fixed window "AVAILABLE 09:00 AM – 10:30 AM".

**Edit flow dialog**: `AlertDialog` with an obscured `TextField`, Cancel/Confirm —
inline error text on wrong password rather than a second dialog.

## Testing Plan

**Priority 1 — Repository/DataSource:**
- `office_location_repository_impl`: save persists, `getOfficeLocation` returns it,
  edit overwrites the single row (not appends).
- `attendance_repository_impl`: `markAttendance` persists a record; `getTodayRecord`
  correctly filters to today only (boundary-test around midnight).
- `geolocator_location_datasource`: pure-function permission-mapping logic tested in
  isolation from the real `Geolocator` static API.

**Priority 2 — State (highest value, business rules live here):**
- `AttendanceBloc.canMarkAttendance` is false when: no office location, out of range,
  outside the time window, already marked today, or location access isn't
  `preciseGranted` — one test per reason, asserting the specific disabled-reason text.
- `canMarkAttendance` is true only when all conditions hold simultaneously.
- Edit flow: wrong password → error state, office location unchanged; correct password
  → office location updates.
- `LocationAccessCubit`: each permission-check outcome maps to the correct state.

**Priority 3 — Widget (optional, valuable since the UI is the deliverable):**
`MarkAttendanceCard` renders the right visual per state; office card button label flips
Set↔Edit; onboarding alert shows Settings/Cancel.

**Priority 4 — Golden (optional):** distance ring in red vs green states.

## Dependencies

New packages needed in `pubspec.yaml`:
- `geolocator` — precise-location permission handling, position stream, distance calc.
- `flutter_map` + `latlong2` — OSM map tile rendering (no API key required).
- `shared_preferences` — lightweight singleton flags where Drift would be overkill.
- dev: `bloc_test`, `mocktail` — for mocking the three repositories in bloc tests.
