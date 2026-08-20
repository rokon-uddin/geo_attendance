import 'package:flutter/material.dart';
import '../../domain/entities/office_location_with_department.dart';

class OfficeLocationDetailPage extends StatelessWidget {
  final OfficeLocationWithDepartment item;

  const OfficeLocationDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final location = item.officeLocation;
    return Scaffold(
      appBar: AppBar(title: Text(location.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _DetailRow(label: 'Department', value: item.department.name),
          _DetailRow(label: 'Latitude', value: location.latitude.toStringAsFixed(6)),
          _DetailRow(label: 'Longitude', value: location.longitude.toStringAsFixed(6)),
          _DetailRow(label: 'Geofence radius', value: '${location.radiusMeters.toStringAsFixed(0)} m'),
          if (location.address != null) _DetailRow(label: 'Address', value: location.address!),
          _DetailRow(label: 'Active', value: location.isActive ? 'Yes' : 'No'),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: Theme.of(context).textTheme.labelLarge),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
