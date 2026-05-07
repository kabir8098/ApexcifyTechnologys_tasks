import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../controllers/splash_controller.dart';


class ScreenSplash extends StatelessWidget {
  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lottie Animation
            Image.asset("assets/images/1754240783263-removebg-preview.png"),
            SizedBox(height: 100.h),

            Text(
              "My App",
              style: TextStyle(
                fontSize: 25.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "Powered by Flutter",
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}