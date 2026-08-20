import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/range_status_badge.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_block_reason.dart';

void main() {
  testWidgets('RangeStatusBadge shows OUT OF RANGE copy for outOfRange', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.outOfRange))),
    );

    expect(find.text('OUT OF RANGE'), findsOneWidget);
    expect(
      find.text('Move within 50 meters of the designated office location to enable check-in.'),
      findsOneWidget,
    );
  });

  testWidgets('RangeStatusBadge shows IN RANGE copy when none', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.none))),
    );

    expect(find.text('IN RANGE'), findsOneWidget);
  });

  testWidgets('RangeStatusBadge shows OUTSIDE WINDOW copy for outsideWindow, not OUT OF RANGE', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.outsideWindow))),
    );

    expect(find.text('OUTSIDE WINDOW'), findsOneWidget);
    expect(find.text('OUT OF RANGE'), findsNothing);
  });

  testWidgets('RangeStatusBadge shows SETUP NEEDED copy for officeLocationNotSet', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.officeLocationNotSet)),
      ),
    );

    expect(find.text('SETUP NEEDED'), findsOneWidget);
  });

  testWidgets('RangeStatusBadge shows NO SIGNAL copy for positionUnavailable', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.positionUnavailable)),
      ),
    );

    expect(find.text('NO SIGNAL'), findsOneWidget);
  });

  testWidgets('RangeStatusBadge shows CHECKED IN copy for alreadyMarked', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.alreadyMarked))),
    );

    expect(find.text('CHECKED IN'), findsOneWidget);
  });
}
