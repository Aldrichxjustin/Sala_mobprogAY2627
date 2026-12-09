import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.buttonType = 'outlined',
  });

  final String label;
  final VoidCallback onPressed;
  final String buttonType;

  @override
  Widget build(BuildContext context) {
    switch (buttonType.toLowerCase()) {
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          child: CustomText(
            text: label,
            fontSize: 12,
            color: fbPrimary,
          ),
        );
      case 'elevated':
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: fbPrimary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: CustomText(
            text: label,
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        );
      default:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: fbPrimary,
            side: BorderSide(color: fbPrimary),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: CustomText(
            text: label,
            fontSize: 12,
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        );
    }
  }
}
