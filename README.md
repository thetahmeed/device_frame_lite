A compact Flutter playground that wraps any widget in a Google Pixel 9–style device frame. Useful for quick UI previews without pulling in the full device_frame package.

## Features
- Single `DeviceFrame` widget backed by a Pixel 9 frame and safe-area geometry
- Portrait and landscape rendering with optional frame visibility
- Pass any child screen (e.g., your `Scaffold`) and keep native padding/media query data in sync

## Quick start
1) Install dependencies: `flutter pub get`
2) Run the demo app: `flutter run`

## Usage
```dart
return DeviceFrame(
	orientation: Orientation.portrait, // (Optional) or Orientation.landscape
	isFrameVisible: true,              // (Optional) hide to see just the clipped screen
	screen: Scaffold(
		appBar: AppBar(title: const Text('Device Frame Lite')),
		body: const Center(child: Text('Hello, Device Frame!')),
	),
);
```

### Props
- `screen` (Widget, required): The content to display inside the device.
- `orientation` (Orientation): Toggles portrait/landscape layout.
- `isFrameVisible` (bool): Show or hide the painted hardware frame.

### Notes
- The current build ships with a single device profile (Pixel 9). Extend `DeviceInfo` in `lib/frame/device_frame.dart` to add more frames.
- MediaQuery padding is adjusted to respect safe areas for both orientations.

## Acknowledgement
Inspired by and simplified from device_frame: https://pub.dev/packages/device_frame
