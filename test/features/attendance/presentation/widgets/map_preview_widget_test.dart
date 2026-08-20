import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/map_preview.dart';

void main() {
  testWidgets('does not throw when the office location is set for the first time', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: MapPreview())));
    await tester.pump();

    // "not set" -> "set" swaps the placeholder Container for FlutterMap in
    // the same build pass — this is the exact transition that crashed with
    // "You need to have the FlutterMap widget rendered at least once
    // before using the MapController" before the didUpdateWidget guard.
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: MapPreview(latitude: 37.4220, longitude: -122.0841))),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not throw when an already-set office location is edited', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: MapPreview(latitude: 37.4220, longitude: -122.0841))),
    );
    await tester.pump();

    // FlutterMap is already mounted here, so this transition should hit the
    // MapController.move() branch rather than relying on initialCenter.
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: MapPreview(latitude: 37.7749, longitude: -122.4194))),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
