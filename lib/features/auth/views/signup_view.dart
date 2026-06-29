import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../Core/constants/app_colors.dart';
import '../../../root.dart';
import '../../../shared/custom_snack.dart';
import '../../../shared/custom_text_field.dart';
import '../widgets/custom_btn.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  bool isLoading = false;

  Future<void> signUp() async {
    if (formKey.currentState!.validate()) {
      setState(() =>isLoading = true);

      try {
        final user = await authRepo.signUp(
          nameController.text.trim(),
          emailController.text.trim(),
          passController.text.trim(),

        );
        setState(() =>isLoading = false);
        if (user != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Root()),
          );
        }
      } catch (e) {
        setState(() =>isLoading = false);
        String errorMsg = "Error in Register";
        if (e is ApiError) {
          print(e.message);
          errorMsg = e.toString();
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Gap(100),
              SvgPicture.asset(
                'assets/logo/logo.svg',
                color: AppColors.primaryColor,
              ),
              CustomText(text: 'Welcome to our food app'),
              Gap(120),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Gap(50),
                      CustomTextField(
                        hintText: 'Name',
                        isPassword: false,
                        controller: nameController,
                      ),
                      Gap(15),
                      CustomTextField(
                        hintText: 'Email Address',
                        isPassword: false,
                        controller: emailController,
                      ),
                      Gap(15),
                      CustomTextField(
                        hintText: 'Password',
                        isPassword: true,
                        controller: passController,
                      ),
                      Gap(30),
                      isLoading
                          ? CupertinoActivityIndicator(color: Colors.white)
                          : CustomAuthButton(
                              text: 'Sign up',
                              color: AppColors.primaryColor,
                              textColor: Colors.white,
                              onTap: signUp,
                            ),
                      Gap(15),
                      CustomAuthButton(
                        text: 'Go To Login ?',
                        textColor: AppColors.primaryColor,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
