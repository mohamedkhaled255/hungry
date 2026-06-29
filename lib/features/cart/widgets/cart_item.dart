import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.image, required this.title, required this.spicy, this.onAdd, this.onMin, this.onRemove, required this.number});
  final String image;
  final String title;
  final String spicy;
  final int number;
  final Function ()? onAdd;
  final Function ()? onMin;
  final Function ()? onRemove;



  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Column(
                children: [
                  Image.network(
                    image,
                    width: 100,


                  ),
                  CustomText(text: title, weight: FontWeight.bold),
                  CustomText(
                    text: "spicy : $spicy",

                  ),
                ],
              ),
            ),

            Column(
              children: [
                Row(

                  children: [
                    GestureDetector(
                      onTap: onAdd,
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                    Gap(20),
                    CustomText(text: number.toString(), size: 25),
                    Gap(20),
                    GestureDetector(
                      onTap: onMin,
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.remove, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Gap(50),
                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: CustomText(
                      text: 'Remove',
                      color: Colors.white,
                      size: 20,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
