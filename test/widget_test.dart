import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:geo_attendance/features/office_location/domain/entities/department.dart';
import 'package:geo_attendance/features/office_location/domain/entities/office_location.dart';
import 'package:geo_attendance/features/office_location/domain/entities/office_location_with_department.dart';
import 'package:geo_attendance/features/office_location/presentation/widgets/office_location_card.dart';

void main() {
  testWidgets('OfficeLocationCard shows name, department and radius', (WidgetTester tester) async {
    final item = OfficeLocationWithDepartment(
      officeLocation: OfficeLocation(
        id: 'loc-1',
        name: 'Head Office',
        departmentId: 'dept-1',
        latitude: 23.8103,
        longitude: 90.4125,
        radiusMeters: 100,
        createdAt: DateTime(2026, 1, 1),
      ),
      department: const Department(id: 'dept-1', name: 'Engineering'),
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: OfficeLocationCard(item: item)),
    ));

    expect(find.text('Head Office'), findsOneWidget);
    expect(find.textContaining('Engineering'), findsOneWidget);
    expect(find.textContaining('100m radius'), findsOneWidget);
  });
}
