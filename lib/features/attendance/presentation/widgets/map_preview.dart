import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlong;

/// Screen-space position and rotation for the "current location is
/// off-screen" edge arrow. `angleRadians` is the clockwise rotation to apply
/// to an icon that points up (north) by default, e.g. [Icons.navigation].
class OffScreenArrow {
  final Offset position;
  final double angleRadians;

  const OffScreenArrow({required this.position, required this.angleRadians});
}

/// Computes where to draw an edge-of-map arrow pointing at [target] when it
/// falls outside the visible [boxSize], and the angle to rotate it.
///
/// Uses a flat equirectangular approximation rather than flutter_map's full
/// Web Mercator camera — this widget's map is non-interactive with a fixed
/// center/zoom, and at the ~tens-to-hundreds-of-meters scale this feature
/// operates at, the approximation error is negligible.
///
/// Returns `null` when [target] is already within the visible box (no arrow
/// needed). [boundsMargin] shrinks the "is it visible" check so the arrow
/// only appears once the target marker itself would be fully off-canvas, not
/// just touching the edge. [edgeMargin] insets the arrow's drawn position
/// from the box edge so it doesn't get clipped.
OffScreenArrow? computeOffScreenArrow({
  required latlong.LatLng center,
  required latlong.LatLng target,
  required Size boxSize,
  required double zoom,
  double boundsMargin = 10,
  double edgeMargin = 16,
}) {
  final latRad = center.latitude * math.pi / 180;
  const metersPerDegLat = 111320.0;
  final metersPerDegLon = 111320.0 * math.cos(latRad);

  final dyMeters = (target.latitude - center.latitude) * metersPerDegLat;
  final dxMeters = (target.longitude - center.longitude) * metersPerDegLon;

  final metersPerPixel = 156543.03392 * math.cos(latRad) / math.pow(2, zoom);
  final px = dxMeters / metersPerPixel;
  final py = -dyMeters / metersPerPixel; // screen y grows downward, north is -y

  final halfW = boxSize.width / 2;
  final halfH = boxSize.height / 2;

  final withinBounds =
      px.abs() <= halfW - boundsMargin && py.abs() <= halfH - boundsMargin;
  if (withinBounds) return null;

  final insetHalfW = halfW - edgeMargin;
  final insetHalfH = halfH - edgeMargin;

  var t = double.infinity;
  if (px != 0) t = math.min(t, insetHalfW / px.abs());
  if (py != 0) t = math.min(t, insetHalfH / py.abs());
  if (!t.isFinite) t = 0;

  final edgePosition = Offset(halfW + px * t, halfH + py * t);
  final angleRadians = math.atan2(px, -py);

  return OffScreenArrow(position: edgePosition, angleRadians: angleRadians);
}

class MapPreview extends StatefulWidget {
  final double? latitude;
  final double? longitude;
  final double? userLatitude;
  final double? userLongitude;

  const MapPreview({
    super.key,
    this.latitude,
    this.longitude,
    this.userLatitude,
    this.userLongitude,
  });

  @override
  State<MapPreview> createState() => _MapPreviewState();
}

class _MapPreviewState extends State<MapPreview> {
  static const double _zoom = 16;

  final MapController _mapController = MapController();
  bool _showLabel = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    if (widget.latitude != null && widget.longitude != null) {
      _revealLabel();
    }
  }

  @override
  void didUpdateWidget(covariant MapPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    final officeChanged =
        widget.latitude != oldWidget.latitude ||
        widget.longitude != oldWidget.longitude;
    if (officeChanged && widget.latitude != null && widget.longitude != null) {
      _revealLabel();
      // Only move the camera if FlutterMap was already mounted as of the
      // previous build (i.e. this is an edit of an existing office
      // location). When latitude/longitude transitions from null to
      // non-null — setting the office location for the first time — the
      // build() below swaps from a placeholder Container to FlutterMap in
      // this same build pass, and didUpdateWidget fires before that
      // build() runs. Calling MapController.move() on a FlutterMap that
      // hasn't rendered even once throws; MapOptions.initialCenter already
      // handles that first-render case correctly on its own.
      if (oldWidget.latitude != null && oldWidget.longitude != null) {
        _mapController.move(latlong.LatLng(widget.latitude!, widget.longitude!), _zoom);
      }
    }
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _mapController.dispose();
    super.dispose();
  }

  void _revealLabel() {
    _hideTimer?.cancel();
    setState(() => _showLabel = true);
    _hideTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showLabel = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final latitude = widget.latitude;
    final longitude = widget.longitude;

    if (latitude == null || longitude == null) {
      return Container(
        height: 160,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Text('Office location not set'),
      );
    }

    final center = latlong.LatLng(latitude, longitude);
    final userPoint =
        widget.userLatitude != null && widget.userLongitude != null
        ? latlong.LatLng(widget.userLatitude!, widget.userLongitude!)
        : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 160,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final boxSize = Size(constraints.maxWidth, 160);
            final offScreenArrow = userPoint == null
                ? null
                : computeOffScreenArrow(
                    center: center,
                    target: userPoint,
                    boxSize: boxSize,
                    zoom: _zoom,
                  );

            return Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: center,
                    initialZoom: _zoom,
                    // keyboardOptions disables arrow-key panning, which is
                    // a separate flutter_map mechanism from `flags` below
                    // (enabled by default regardless of InteractiveFlag) —
                    // invisible on a touch-only real device, but arrow keys
                    // forwarded from a Mac's keyboard to the iOS Simulator
                    // would still pan this "static" map without it.
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.none,
                      keyboardOptions: KeyboardOptions.disabled(),
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.rokon.uddin.geo_attendance',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: center,
                          width: 32,
                          height: 32,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _revealLabel,
                            child: const Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 32,
                            ),
                          ),
                        ),
                        if (userPoint != null)
                          Marker(
                            point: userPoint,
                            width: 20,
                            height: 20,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black38,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                if (offScreenArrow != null)
                  Positioned(
                    left: offScreenArrow.position.dx - 12,
                    top: offScreenArrow.position.dy - 12,
                    child: Transform.rotate(
                      angle: offScreenArrow.angleRadians,
                      child: const Icon(
                        Icons.navigation,
                        color: Colors.blue,
                        size: 24,
                      ),
                    ),
                  ),
                Align(
                  alignment: const Alignment(0, -0.35),
                  child: AnimatedOpacity(
                    opacity: _showLabel ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: IgnorePointer(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface
                              .withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 4),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 14,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Lat: ${latitude.toStringAsFixed(4)}, Lon: ${longitude.toStringAsFixed(4)}',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(fontFamily: 'monospace'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
