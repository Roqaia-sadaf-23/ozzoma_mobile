import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/onboarding_controller.dart';
import '../../../core/constant/colors.dart';

class Custombuttononboarding extends GetView<onboardingControllerImp> {
  const Custombuttononboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7),
      margin: const EdgeInsets.only(bottom: 20),
      height: 60,
      child: MaterialButton(
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
        onPressed: () {
          controller.next();
        },
        color: Appcolor.primarycolor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Text(
          'تابع',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
