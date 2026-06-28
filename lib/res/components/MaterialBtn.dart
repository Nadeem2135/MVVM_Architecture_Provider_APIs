import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:mvvm_r_provider/res/colors.dart';

class Materialbtn extends StatelessWidget {

  final String title;
  final double height;
  final double width;
  final bool loading;
  final VoidCallback onpres;
  const Materialbtn({super.key, required this.title, this. loading = false, required this.onpres, this.height = 0, this.width = 0});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: MaterialButton(
        onPressed: onpres,
        child: loading ? CircularProgressIndicator(color: Colors.white,) : Center(child: Text(title, style: TextStyle(color: AppColors.whiteColor),)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        color: AppColors.btnColor,
      ),
    );
  }
}
