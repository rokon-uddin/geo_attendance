import 'package:flutter/material.dart';
import '../../domain/entities/office_location_with_department.dart';

class OfficeLocationCard extends StatelessWidget {
  final OfficeLocationWithDepartment item;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const OfficeLocationCard({
    super.key,
    required this.item,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final location = item.officeLocation;
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          location.isActive ? Icons.location_on : Icons.location_off,
          color: location.isActive ? Colors.green : Colors.grey,
        ),
        title: Text(location.name),
        subtitle: Text(
          '${item.department.name} • ${location.radiusMeters.toStringAsFixed(0)}m radius'
          '${location.address != null ? '\n${location.address}' : ''}',
        ),
        isThreeLine: location.address != null,
        trailing: onDelete != null
            ? IconButton(icon: const Icon(Icons.delete_outline), onPressed: onDelete)
            : null,
      ),
    );
  }
}
