import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({
    super.key,
    required this.userName,
    required this.profileImage,
  });
  final String userName;
  final String profileImage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              'assets/logo/logo.svg',
              color: AppColors.primaryColor,
              height: 35,
            ),
            CustomText(
              text: userName,
              color: Colors.grey.shade500,
              weight: FontWeight.w500,
              size: 16,
            ),
          ],
        ),
        Spacer(),
        CircleAvatar(radius: 31, backgroundImage: NetworkImage(profileImage)),
      ],
    );
  }
}
