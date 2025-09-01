import 'package:flutter/material.dart';

import '../../../../core/widgets/primary_button.dart';

class AddBottomModal extends StatefulWidget {
  final Function(String) onSave;
  final String label;

  const AddBottomModal({super.key, required this.onSave, required this.label});

  @override
  AddBottomModalState createState() => AddBottomModalState();
}

class AddBottomModalState extends State<AddBottomModal> {
  final TextEditingController _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _contentController,
          decoration: InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(
            title: "Save",
            onPressed: () {
              final noteContent = _contentController.text.trim();
              if (noteContent.isNotEmpty) {
                widget.onSave(noteContent);
                Navigator.of(context).pop();
              }
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }
}
