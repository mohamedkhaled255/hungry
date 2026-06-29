import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/constants/app_colors.dart';


import '../../../shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.image, required this.text, required this.desc, required this.rate});
  final String image,text,desc,rate;


  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                 // top: 95,
                  bottom: -8,
                    child: Image.asset('assets/test/shadow.png')),
                Image.network(
                  image,
                  width: 110,
                  height: 110,
                ),
              ],
            ),
            CustomText(text: text,weight: FontWeight.bold,),
            Gap(2),
            CustomText(text: desc),
            Gap(10),
            Row(
              children: [
                CustomText(text: '⭐ $rate'),
                Spacer(),
                Icon(CupertinoIcons.heart,color: AppColors.primaryColor,)
              ],
            )
          ],
        ),
      ),
    );
  }
}
