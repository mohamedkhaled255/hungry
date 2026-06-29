import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../Core/constants/app_colors.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text,  this.onTap, this.color,  this.width, this.height, this.radius, this.widget, this.gap });

  final String text;
  final VoidCallback? onTap;
  final Color? color;
  final double? width;
  final double? height;
  final double? radius;
  final Widget? widget;
  final double? gap;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width ,
        height: height??55,
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        decoration: BoxDecoration(
          color: color?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(radius??10),

        ),
        child: Row(
          mainAxisAlignment:  MainAxisAlignment.center,
          children: [
            CustomText(text: text,color: Colors.white,weight: FontWeight.w700,),
            Gap(gap ??0.0),
            widget ?? SizedBox.shrink()
          ],
        ),
      ),
    );
  }
}
