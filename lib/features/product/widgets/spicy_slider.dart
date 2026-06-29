import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged});
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/test/pngwing12.png', height: 250),
        Spacer(),
        Column(
          children: [
            CustomText(
              text:
                  'Customize Your Burger\n to Your Tastes. Ultimate \nExperience',
            ),
            Slider(
              max: 1,
              min: 0,
              activeColor: AppColors.primaryColor,
              value: value,
              onChanged: onChanged,
            ),
            Row(
              children: [
                CustomText(text: '️❄️'),
                Gap(100),
                CustomText(text: '️🌶️'),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
