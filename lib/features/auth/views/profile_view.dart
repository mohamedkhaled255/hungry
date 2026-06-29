import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/Core/constants/app_colors.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_model.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/features/auth/widgets/custom_user_text_field.dart';

import 'package:hungry/shared/custom_snack.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController visaController = TextEditingController();
  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  String? selectedImage;
  bool isLoadin=false;
  bool isGuest = false;


  Future<void> autoLogin()async{

    final user = await authRepo.autoLogin();
    setState(()=> isGuest = authRepo.isGuest );

    if(user != null) setState(()=> userModel = user );


  }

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

  Future<void> updateProfile() async {
    try {
      setState(() {
        isLoadin = true;
      });
      final user = await authRepo.updateProfile(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        address: addressController.text.trim(),
        imagePath: selectedImage,
        visa: visaController.text.trim(),
      );
      ScaffoldMessenger.of(context).showSnackBar(customSnack("update profile successfully"));
      setState(() {
        isLoadin = false;
      });

      setState(() {
        userModel = user;
      });
      getProfileData();
    } catch (e) {
      setState(() {
        isLoadin = false;
      });
      String errorMsg = "error update profile Data ";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      print(errorMsg);
    }
  }

  Future<void> logout()async{

      await authRepo.logout();
      await Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=>LoginView()));


  }

  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage.path;
      });
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    autoLogin();
    getProfileData().then((v) {
      print(userModel?.name);
      print(userModel?.email);
      print(userModel?.address);
      print(userModel?.visa);
      print(userModel?.image);
      print(userModel?.token);

      nameController.text = userModel?.name ?? "mohamed";
      emailController.text = userModel?.email ?? "mohamed@gmail.com";
      addressController.text = userModel?.address.toString() ?? "mansura";
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!isGuest) {
      return RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: getProfileData,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: AppColors.primaryColor,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              // leading: GestureDetector(
              //   onTap: () => Navigator.pop(context),
              //   child: Icon(Icons.arrow_back, color: Colors.white, size: 40),
              // ),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.settings, color: Colors.white, size: 30),
                ),
              ],
            ),

            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Skeletonizer(
                  enabled: userModel == null,
                  child: Column(
                    children: [
                      userModel == null
                          ? CupertinoActivityIndicator(color: Colors.white)
                          : Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          // color: Colors.white,
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(
                              userModel!.image ??
                                  "https://tse1.mm.bing.net/th/id/OIP.cUtQFXjRgJjwc1EYf18j4wHaEc?cb=ucfimg2&ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3",
                            ),
                            fit: BoxFit.fill,
                          ),
                          // borderRadius: BorderRadius.circular(15),
                          border: Border.all(width: 5, color: Colors.white),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: selectedImage != null
                            ? Image.file(
                          File(selectedImage!),
                          fit: BoxFit.cover,
                        )
                            : (userModel?.image != null &&
                            userModel!.image!.isNotEmpty)
                            ? Image.network(
                          userModel!.image!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, err, builder) =>
                              Icon(Icons.person, color: Colors.red,),
                        )
                            : Icon(Icons.person_2,),
                      ),
                      Gap(15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: pickImage,
                            child: Card(
                              elevation: 0.0,
                              color: const Color.fromARGB(255, 6, 78, 13),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 8,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomText(
                                      text: 'Upload',
                                      weight: FontWeight.w500,
                                      color: Colors.white,
                                      size: 13,
                                    ),
                                    Gap(10),
                                    Icon(
                                      CupertinoIcons.camera,
                                      size: 17,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: pickImage,
                            child: Card(
                              elevation: 0.0,
                              color: const Color.fromARGB(255, 111, 2, 40),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 8,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomText(
                                      text: 'Remove',
                                      weight: FontWeight.w500,
                                      color: Colors.white,
                                      size: 13,
                                    ),
                                    Gap(10),
                                    Icon(
                                      CupertinoIcons.trash,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      Gap(35),
                      CustomUserTextField(
                        label: 'Name',
                        controller: nameController,
                      ),
                      Gap(25),
                      CustomUserTextField(
                        label: 'Email',
                        controller: emailController,
                      ),
                      Gap(25),
                      CustomUserTextField(
                        label: 'Address',
                        controller: addressController,
                      ),
                      Gap(20),
                      Divider(),
                      Gap(10),

                      userModel?.visa == null
                          ? CustomUserTextField(
                        textInputType: TextInputType.number,
                        label: 'Add visa Number',
                        controller: visaController,
                      )
                          : ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        tileColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 16,
                        ),
                        leading: Image.asset(
                          'assets/icons/profileVisa.png',
                          width: 50,
                        ),
                        title: CustomText(
                          text: 'Debit card',
                          size: 15,
                          weight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        subtitle: CustomText(
                          weight: FontWeight.bold,
                          text:
                          userModel?.visa.toString() ??
                              '**** **** **** ****',
                          size: 18,
                          color: Colors.black,
                        ),
                        trailing: Radio<String>(
                          activeColor: AppColors.primaryColor,
                          value: 'Visa',
                          groupValue: 'Visa',
                          onChanged: (v) {},
                        ),
                      ),
                      Gap(400),
                    ],
                  ),
                ),
              ),
            ),
            bottomSheet: Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              height: 90,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15),
                  topLeft: Radius.circular(15),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  isLoadin ? CupertinoActivityIndicator() : GestureDetector(
                    onTap: updateProfile,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),

                        color: AppColors.primaryColor,
                      ),
                      child: Row(
                        children: [
                          CustomText(
                            text: 'Edit profile',
                            color: Colors.white,
                            size: 18,
                          ),
                          Gap(5),
                          Icon(Icons.edit, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: logout,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.circular(8),

                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            CustomText(
                              text: 'logout',
                              color: AppColors.primaryColor,
                              size: 18,
                            ),
                            Gap(5),
                            Icon(
                              Icons.exit_to_app,
                              color: AppColors.primaryColor,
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
    } else if (isGuest) {
      return Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Text('Guest Mode')),
            Gap(20),
            CustomButton(
              onTap:
                  () =>
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (c) => LoginView()),
                  ),
              text: 'Go to Login',
            ),
          ],
        ),
      );
    }
    return SizedBox();
  }


}
