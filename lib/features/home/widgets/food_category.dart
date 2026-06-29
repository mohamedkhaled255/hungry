import 'package:flutter/material.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class FoodCategory extends StatefulWidget {
   const FoodCategory({super.key, required this.selectedIndex, required this.category});
    final int selectedIndex;
   final List category;

  @override
  State<FoodCategory> createState() => _FoodCategoryState();
}

class _FoodCategoryState extends State<FoodCategory> {
  late int selectedIndex;
  @override
  void initState() {
    // TODO: implement initState
    selectedIndex=widget.selectedIndex;
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.category.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 8),
              height: 50,
              decoration: BoxDecoration(
                color: selectedIndex == index
                    ? AppColors.primaryColor
                    : Color(0xffF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),

              padding: EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
              child: CustomText(
                text: widget.category[index],
                color: selectedIndex == index
                    ? Colors.white
                    : Colors.grey.shade700,
                weight: FontWeight.w600,
              ),
            ),
          );
        }),
      ),
    );
  }
}
