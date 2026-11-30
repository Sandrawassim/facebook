import 'package:flutter/material.dart';
import 'package:facebook/core/app_colors.dart';

class AppButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color textColor;
  final Color borderColor;
  final String text;
  final void Function() onPressed;

  const AppButton({
    super.key,
    this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    required this.text,
    this.borderColor = AppColors.darkblue,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shadowColor: Colors.transparent,
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: borderColor,
            width: 1,
          ),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: textColor, fontSize: 16),
      ),
    );
  }
}