import 'package:flutter/material.dart';

class CustomDialog extends StatefulWidget {
  final String title;
  final Future<void> Function(String) onSave;

  const CustomDialog({
    super.key,
    required this.title,
    required this.onSave,
  });

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _titleController,
        decoration: const InputDecoration(
          labelText: 'Task',
          border: OutlineInputBorder(),
        ),
        autofocus: true,
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () async {
            if (_titleController.text.isNotEmpty) {
              await widget.onSave(_titleController.text);
              Navigator.of(context).pop();
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
