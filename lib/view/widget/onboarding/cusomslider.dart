import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/datasource/Static/static.dart';
import '/controller/onboarding_controller.dart';
import '/core/constant/colors.dart';

class CusomSlideronboarding extends GetView<onboardingControllerImp> {
  const CusomSlideronboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pagecontroller,
      onPageChanged: (value) {
        controller.onpagechange(value);
      },
      itemCount: onboardinglist.length,
      itemBuilder:
          (context, i) => Column(
            children: [
        
                  const SizedBox(height: 40),
                  Expanded(
                    child:Container(child:  onboardinglist[i].title,)
                     
                     
                    
                  ),
                 // SizedBox(height: 20),
                  Expanded(
                    child: Image.asset(
                      onboardinglist[i].image!,
                     width: Get.width / 1.9, 
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 40),
                  Expanded(
                    child: 
                     Container(child:  onboardinglist[i].body,)
                  ),
               
            ],
          ),
    );
  }
}
