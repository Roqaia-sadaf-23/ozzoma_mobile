import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constant/routes.dart';
import '../core/services/serveses.dart';
import '../data/datasource/Static/static.dart';
import '../view/screen/Auth/Signup.dart';



// ignore: camel_case_types
class cardazooma_controllerrImp extends GetxController {

  @override
  gotosubsecribePage() {
   Get.toNamed(Approutes.Signup);
    update();
  }

  @override
  void onInit() {
   
    super.onInit();
  }
}
