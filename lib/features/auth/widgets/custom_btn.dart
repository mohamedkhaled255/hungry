import 'package:flutter/material.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CustomAuthButton extends StatelessWidget {
  const CustomAuthButton({
    super.key,
    required this.text, this.onTap, this.color, this.textColor,
  });


  final Function()? onTap;
  final String text;
  final Color? color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(8),
          color:color?? Colors.white,
        ),
        child: Center(
          child: CustomText(
            text: text,
            weight: FontWeight.w700,
            color:textColor?? AppColors.primaryColor,
            size: 18,
          ),
        ),
      ),
    );
  }
}
