import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart' as latlong;
import 'package:geo_attendance/features/attendance/presentation/widgets/map_preview.dart';

void main() {
  const center = latlong.LatLng(40.7128, -74.0060);
  const boxSize = Size(320, 160);

  test('returns null when the target is at the center', () {
    final result = computeOffScreenArrow(center: center, target: center, boxSize: boxSize, zoom: 16);
    expect(result, isNull);
  });

  test('returns null when the target is well within the visible box', () {
    // A few meters away — comfortably inside a 320x160 box at zoom 16.
    final target = latlong.LatLng(center.latitude + 0.00005, center.longitude);
    final result = computeOffScreenArrow(center: center, target: target, boxSize: boxSize, zoom: 16);
    expect(result, isNull);
  });

  test('points due north when the target is far north of center', () {
    final target = latlong.LatLng(center.latitude + 0.05, center.longitude);
    final result = computeOffScreenArrow(center: center, target: target, boxSize: boxSize, zoom: 16);

    expect(result, isNotNull);
    // North = up on screen = angle 0 for an icon that points up by default.
    expect(result!.angleRadians, closeTo(0, 0.01));
    // Clamped to the top edge, horizontally centered.
    expect(result.position.dx, closeTo(boxSize.width / 2, 0.5));
    expect(result.position.dy, lessThan(boxSize.height / 2));
  });

  test('points due east when the target is far east of center', () {
    final target = latlong.LatLng(center.latitude, center.longitude + 0.05);
    final result = computeOffScreenArrow(center: center, target: target, boxSize: boxSize, zoom: 16);

    expect(result, isNotNull);
    expect(result!.angleRadians, closeTo(math.pi / 2, 0.01));
    expect(result.position.dx, greaterThan(boxSize.width / 2));
    expect(result.position.dy, closeTo(boxSize.height / 2, 0.5));
  });

  test('clamped position stays within the box bounds', () {
    final target = latlong.LatLng(center.latitude + 0.05, center.longitude + 0.05);
    final result = computeOffScreenArrow(center: center, target: target, boxSize: boxSize, zoom: 16);

    expect(result, isNotNull);
    expect(result!.position.dx, inInclusiveRange(0, boxSize.width));
    expect(result.position.dy, inInclusiveRange(0, boxSize.height));
  });
}
