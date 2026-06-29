import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/constants/app_colors.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/signup_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_text.dart';

import '../../../shared/custom_snack.dart';
import '../../../shared/custom_text_field.dart';
import '../widgets/custom_btn.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AuthRepo authRepo = AuthRepo();
  bool isLoading = false;

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      try {
        setState(() =>isLoading = true);
        final user = await authRepo.login(
          emailController.text.trim(),
          passwordController.text.trim(),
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
        String errorMsg = "unhandled Login error";
        if (e is ApiError) {
          errorMsg = e.toString();
          ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
        }
      }
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController.text ="elbuz@gmail.com";
    passwordController.text="123456789";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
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
                Gap(10),
                CustomText(
                  text: 'Welcome Back ,Discover the fast food',
                  size: 13,
                  weight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
                Gap(70),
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
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(60),
                          CustomTextField(
                            hintText: 'Email Address',
                            isPassword: false,
                            controller: emailController,
                          ),
                          Gap(20),
                          CustomTextField(
                            hintText: 'password',
                            isPassword: true,
                            controller: passwordController,
                          ),
                          Gap(30),
                          isLoading
                              ? CupertinoActivityIndicator(color: Colors.white)
                              : CustomAuthButton(
                                  text: 'Login',
                                  color: AppColors.primaryColor,
                                  textColor: Colors.white,
                                  onTap: login,
                                ),
                          Gap(15),
                          CustomAuthButton(
                            text: 'Create Account',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignupView(),
                                ),
                              );
                            },
                          ),
                          Gap(15),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Root()),
                              );
                            },
                            child: CustomText(
                              text: 'Continue as a guest ?',
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
