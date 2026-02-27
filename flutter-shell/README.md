# Moonlight Flutter Shell

This folder contains a cross-platform Flutter UI shell for Moonlight.

Scope:
- Flutter: onboarding, host list UX, settings, account flow.
- Native: stream session, video/audio pipeline, touch/gamepad input.

## Run

```bash
cd flutter-shell
flutter pub get
flutter run
```

## Bridge Contract

Flutter uses channel: `com.limelight.shell/bridge`.

Methods:
- `isNativeBridgeAvailable() -> bool`
- `openHostList() -> void`
- `startStream(Map<String, dynamic> request) -> void`
- `stopStream() -> void`

Current status:
- Android: implemented in
  `android/app/src/main/kotlin/com/limelight/fluttershell/MainActivity.kt`.
- iOS: not implemented yet (Flutter catches missing plugin and treats bridge
  as unavailable).

## Android Bridge Behavior

- `openHostList` starts native Moonlight host list activity: `com.limelight.PcView`.
- `startStream` currently forwards request extras and opens host list activity.
- Stream lifecycle remains in native Moonlight app.

## Next Steps

1. Replace demo `startStream` extra mapping with agreed key contract.
2. Add iOS native bridge in `Runner` with the same channel/method names.
3. Move host list and settings screens from native app into Flutter incrementally.
