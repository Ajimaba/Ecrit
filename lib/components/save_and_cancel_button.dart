import 'package:flutter/material.dart';

class SaveAndCancelButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onPressed;

  const SaveAndCancelButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
      onPressed: onPressed,
      child: Text(buttonName),
    );
  }
}
