import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_button.dart';

import '../../../shared/custom_text.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          padding: EdgeInsets.only(bottom: 100, top: 10),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Image.asset('assets/test/image5.png', width: 100),
                        Column(children: [
                          CustomText(text: 'Hamburger', weight: FontWeight.bold),
                          CustomText(text: 'Qty : x3', weight: FontWeight.bold),
                          CustomText(text: 'Price : 20\$', weight: FontWeight.bold),
                        ],)
                      ],
                    ),
                    Gap(20),
                    CustomButton(text: 'Order Now',color: Colors.grey.shade400,width: double.infinity,)
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
