import 'package:flutter/material.dart';

/// Returns the entered password via `Navigator.pop(password)`; the caller
/// (AttendanceScreen) is responsible for sending it to the bloc and showing
/// the "incorrect password" error, since verification is async.
class EditOfficeLocationDialog extends StatefulWidget {
  const EditOfficeLocationDialog({super.key});

  @override
  State<EditOfficeLocationDialog> createState() => _EditOfficeLocationDialogState();
}

class _EditOfficeLocationDialogState extends State<EditOfficeLocationDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirm Authorization'),
      content: TextField(
        controller: _controller,
        obscureText: true,
        autofocus: true,
        decoration: InputDecoration(labelText: 'Password', errorText: _error),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        FilledButton(onPressed: _submit, child: const Text('Confirm')),
      ],
    );
  }

  void _submit() {
    if (_controller.text.isEmpty) {
      setState(() => _error = 'Enter the authorization password.');
      return;
    }
    Navigator.of(context).pop(_controller.text);
  }
}
