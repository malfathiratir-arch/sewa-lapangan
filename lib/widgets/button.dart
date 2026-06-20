import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback? onPressedButton;
  final bool isLoading;
  final double? widthButton;
  final double? heightButton;

  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressedButton,
    this.isLoading = false,
    this.widthButton,
    this.heightButton,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthButton,
      height: heightButton ?? 50,
      child: ElevatedButton(
        onPressed: (onPressedButton != null && !isLoading)
            ? onPressedButton
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          disabledBackgroundColor: Colors.grey,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                textButton,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }
}