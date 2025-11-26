import 'package:flutter/material.dart';
import 'package:grammar_test/core/themes/app_color.dart';
import 'package:grammar_test/core/themes/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    // final res = Responsive(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColor.primaryColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          text,
          style: AppTextStyles.heading2(color: AppColor.whitColor),
        ),
      ),
    );
  }
}
