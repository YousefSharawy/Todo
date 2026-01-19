import 'package:flutter/material.dart';

/// Dialog for unsaved changes confirmation
class UnsavedChangesDialog extends StatelessWidget {
  final VoidCallback onDiscard;
  final VoidCallback onSave;

  const UnsavedChangesDialog({
    super.key,
    required this.onDiscard,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Unsaved Changes'),
      content: const Text(
        'You have unsaved changes. Do you want to save them before leaving?',
      ),
      actions: [
        TextButton(
          onPressed: onDiscard,
          child: const Text('Discard'),
        ),
        TextButton(
          onPressed: onSave,
          child: const Text(
            'Save',
            style: TextStyle(color: Color(0xFF7C4DFF)),
          ),
        ),
      ],
    );
  }
}