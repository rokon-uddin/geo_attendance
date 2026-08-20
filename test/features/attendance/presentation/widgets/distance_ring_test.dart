import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/distance_ring.dart';

void main() {
  testWidgets('shows meters when distance is 1000m or less', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: DistanceRing(distanceMeters: 850, inRange: false))),
    );

    expect(find.text('850m'), findsOneWidget);
  });

  testWidgets('shows kilometers with one decimal when distance exceeds 1000m', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: DistanceRing(distanceMeters: 1144, inRange: false))),
    );

    expect(find.text('1.1km'), findsOneWidget);
  });

  testWidgets('shows a placeholder when distance is unknown', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: DistanceRing(distanceMeters: null, inRange: false))),
    );

    expect(find.text('--'), findsOneWidget);
  });
}
