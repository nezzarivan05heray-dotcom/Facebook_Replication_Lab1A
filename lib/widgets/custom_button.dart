
import 'package:flutter/material.dart';
import 'custom_text.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.buttonType,
    required this.buttonName,
    required this.onPressed,
    this.fontColor = Colors.white,
    this.outlineColor = Colors.transparent,
  });

  final String buttonType;
  final String buttonName;
  final VoidCallback onPressed;
  final Color fontColor;
  final Color outlineColor;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final buttonStyle = ButtonStyle(
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    final buttonText = CustomText(
      text: widget.buttonName,
      fontSize: 14,
      color: widget.fontColor,
      fontWeight: FontWeight.w600,
    );

    switch (widget.buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: widget.onPressed,
          style: buttonStyle.copyWith(
            side: WidgetStateProperty.all(
              BorderSide(color: widget.outlineColor),
            ),
          ),
          child: buttonText,
        );

      case 'text':
        return TextButton(
          onPressed: widget.onPressed,
          style: buttonStyle,
          child: buttonText,
        );

      case 'elevated':
      default:
        return ElevatedButton(
          onPressed: widget.onPressed,
          style: buttonStyle.copyWith(
            backgroundColor: WidgetStateProperty.all(
              widget.outlineColor,
            ),
          ),
          child: buttonText,
        );
    }
  }
}
