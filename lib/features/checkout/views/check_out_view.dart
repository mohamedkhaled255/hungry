import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/constants/app_colors.dart';
import 'package:hungry/features/checkout/widgets/order_details_widget.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../Core/network/api_error.dart';
import '../../../shared/custom_button.dart';
import '../../../shared/custom_snack.dart';
import '../../auth/data/auth_repo.dart';
import '../../auth/data/user_model.dart';

class CheckOutView extends StatefulWidget {
  const CheckOutView({super.key, required this.totalPrice});
  final String totalPrice;

  @override
  State<CheckOutView> createState() => _CheckOutViewState();
}

class _CheckOutViewState extends State<CheckOutView> {
  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  String selectedMethod = 'Cash';

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errorMsg = "error get profile Data ";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    getProfileData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Order Summary',
                size: 20,
                weight: FontWeight.w500,
              ),
              Gap(20),
              OrderDetailsWidget(
                order: widget.totalPrice??"100",
                taxes: '3.5',
                fees: '40.33',
                total: (double.parse(widget.totalPrice) + 3.5 + 40.33).toStringAsFixed(2),
                time: '15 - 30 min',
              ),
              Gap(60),
              CustomText(
                text: 'Payment methods',
                size: 20,
                weight: FontWeight.w500,
              ),
              Gap(20),
              ListTile(
                onTap: () => setState(() => selectedMethod = 'Cash'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                tileColor: Color(0xff3c2f2f),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
                leading: Image.asset('assets/icons/dollarIcon.png', width: 50),
                title: CustomText(
                  text: 'Cash on Delivery',
                  size: 20,
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: 'Cash',
                  groupValue: selectedMethod,
                  onChanged: (v) => setState(() => selectedMethod = v!),
                ),
              ),
              Gap(10),
             userModel?.visa==null? SizedBox.shrink(): ListTile(
                onTap: () => setState(() => selectedMethod = 'Visa'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                tileColor: Colors.blue.shade900,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 16,
                ),
                leading: Image.asset('assets/icons/visa.png', width: 50),
                title: CustomText(
                  text: 'Debit card',
                  size: 20,
                  color: Colors.white,
                ),
                subtitle: CustomText(
                  text: userModel?.visa?? '3566 **** **** 0505',
                  size: 20,
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: 'Visa',
                  groupValue: selectedMethod,
                  onChanged: (v) => setState(() => selectedMethod = v!),
                ),
              ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    activeColor: Color(0xffEF2A39),
                    value: true,
                    onChanged: (v) {},
                  ),
                  CustomText(text: 'Save card details for future payments'),
                ],
              ),
              Gap(200),
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        padding: EdgeInsets.all(10),
        height: 100,
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),

          color: Colors.white,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: 'Total', weight: FontWeight.w800, size: 20),
                Gap(10),
                CustomText(text: '\$ ${(double.parse(widget.totalPrice) + 3.5 + 40.33).toStringAsFixed(2)}', weight: FontWeight.w800, size: 20),
              ],
            ),
            Spacer(),
            CustomButton(
              text: 'Pay Now',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Colors.transparent,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 200,
                        ),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(12),

                            color: Colors.white,
                          ),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: AppColors.primaryColor,
                                child: Icon(Icons.check, color: Colors.white,size: 30,),
                              ),
                              Gap(5),
                              CustomText(
                                text: 'Success !',
                                color: AppColors.primaryColor,
                                size: 30,
                                weight: FontWeight.bold,
                              ),
                              Gap(5),
                              CustomText(
                                text:
                                    'Your payment was successful \nA receipt for this purchase has\n been sent to your email',
                                size: 12,
                                color: Colors.grey.shade500,
                              ),
                              Gap(10),
                              CustomButton(text: 'Go Back',onTap: (){
                                Navigator.pop(context);
                              },)
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
