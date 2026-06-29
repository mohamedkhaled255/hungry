import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'custom_text.dart';

SnackBar customSnack(errorMsg){

  return SnackBar(
      behavior:  SnackBarBehavior.floating,
      elevation: 10,
      clipBehavior: Clip.none,
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      margin:  EdgeInsets.only(bottom: 30,right: 20,left: 20),
      backgroundColor: Colors.red,
      content: Row(
        children: [Icon(Icons.info,color: Colors.white,),Gap(15),Expanded(child: CustomText(text: errorMsg))],
      ));
}