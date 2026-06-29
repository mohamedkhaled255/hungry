import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.isPassword,
    required this.controller,
  });

  final String hintText;
  final bool isPassword;
  final TextEditingController controller;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  @override
  void initState() {
    // TODO: implement initState
    _obscureText = widget.isPassword;
    super.initState();
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: (v) {
        if (v == null || v.isEmpty) {
          return 'please fill ${widget.hintText}';
        }
        null;
      },

      obscureText: _obscureText,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword == true
            ? GestureDetector(
                onTap: _togglePassword,
                child: Icon(CupertinoIcons.eye,color: AppColors.primaryColor,),
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        hintStyle: TextStyle(color: AppColors.primaryColor),
        hintText: widget.hintText,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
