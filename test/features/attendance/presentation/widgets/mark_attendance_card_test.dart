import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/mark_attendance_card.dart';

void _noop() {}

void main() {
  testWidgets('shows Mark Attendance and is disabled when canMark is false', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MarkAttendanceCard(
            canMark: false,
            isMarking: false,
            alreadyMarked: false,
            errorMessage: null,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Mark Attendance'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('is enabled and tappable when canMark is true', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MarkAttendanceCard(
            canMark: true,
            isMarking: false,
            alreadyMarked: false,
            errorMessage: null,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(FilledButton));
    expect(tapped, isTrue);
  });

  testWidgets('shows an unlocked icon (not a lock) when canMark is true', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MarkAttendanceCard(
            canMark: true,
            isMarking: false,
            alreadyMarked: false,
            errorMessage: null,
            onPressed: _noop,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.lock_open), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsNothing);
  });

  testWidgets('shows a locked icon when canMark is false and not already marked', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MarkAttendanceCard(
            canMark: false,
            isMarking: false,
            alreadyMarked: false,
            errorMessage: null,
            onPressed: _noop,
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.byIcon(Icons.lock_open), findsNothing);
  });

  testWidgets('shows Checked In state once already marked', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MarkAttendanceCard(
            canMark: false,
            isMarking: false,
            alreadyMarked: true,
            errorMessage: null,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Checked In'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });
}
