import 'package:ecrit/components/save_and_cancel_button.dart';
import 'package:flutter/material.dart';

class DialogueBox extends StatelessWidget {
  final controlller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogueBox({super.key, required this.onSave, required this.onCancel, required this.controlller});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Theme.of(context).colorScheme.primary),
          ),
          content: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              // border: Border.all(color: Theme.of(context).colorScheme.primary),
            ),
            height: 140,
            width: screenWidth * 0.9,
            child: Column(
              children: [
                // New Task textfield
                TextField(decoration: InputDecoration(hintText: 'New Task'),
                controller: controlller,),
                SizedBox(height: 5),

                // Time and alert
                Row(
                  children: [
                    Icon(Icons.alarm),
                    SizedBox(width: 5,),
                    Icon(Icons.calendar_month_rounded),
                  ],
                ),
                Spacer(),

                // Save and cancel
                Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SaveAndCancelButton(buttonName: 'Cancel', onPressed: onCancel),
                    SizedBox(width: 5,),
                    SaveAndCancelButton(buttonName: 'Save', onPressed: onSave),
                  ],
                ),
              ],
            ),
          ),
        );
  }
}