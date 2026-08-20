# Geo Attendance

A single-office, geofenced attendance app: set an office location once, then check in only
when you're physically within range and inside the allowed time window.

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.47.0+ (Dart ^3.13.0)
- To run on **iOS**: Xcode, with an iOS Simulator installed. No CocoaPods setup needed —
  dependencies resolve via Swift Package Manager.
- To run on **Android**: Android Studio with an Android SDK + emulator (AVD) set up.
- An editor: [VS Code](https://code.visualstudio.com/) with the Dart/Flutter extensions
  (recommended automatically — see below), or Android Studio with the Flutter plugin.

## Setup

```bash
git clone <repo-url>
cd geo_attendance
flutter pub get
```

That's it — generated code (`.freezed.dart`, `.g.dart`, DI config) is committed, so no
`build_runner` step is required for a first run. If you change an entity, model, or any
`@injectable`-annotated class, regenerate with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Running

### VS Code

Open the project folder — it'll prompt you to install the recommended Dart/Flutter
extensions if they're missing. Pick a target device from the status bar (bottom right),
then press **F5** (or *Run → Start Debugging*). A ready-made launch configuration
(`.vscode/launch.json`) is included for debug/profile/release modes.

### Android Studio

Open the project folder (`File → Open`, select this directory). The Flutter plugin will
detect it automatically; a shared **main.dart** run configuration is included. Pick a
device/emulator from the toolbar dropdown and hit **Run**.

### Command line

```bash
flutter emulators --launch <emulator_id>   # or open Simulator.app on macOS
flutter run
```

## iOS signing (physical devices only)

The simulator needs no signing setup. To run on a **physical iPhone**, open
`ios/Runner.xcworkspace` in Xcode once and, under *Runner → Signing & Capabilities*, switch
the Team to your own Apple ID/Developer account — the committed team ID belongs to this
project's original author's account and won't match yours.

## Location permissions

Android and iOS permission declarations are already configured
(`AndroidManifest.xml` / `Info.plist`). On first launch the app will prompt for **precise**
location access — grant it (and enable "Precise Location" in Settings if the OS only offers
approximate access) to get past onboarding.

## Debugging without being at the office

`AppConstants.debugBypassAttendanceRules` (`lib/core/constants/app_constants.dart`) lifts
the 09:00–10:30 check-in window and widens the allowed radius to 200m, for local testing.
It's a no-op outside debug builds (gated by `kDebugMode`) regardless of its value, so it's
safe to leave on while developing.

## Tests

```bash
flutter analyze
flutter test
```
