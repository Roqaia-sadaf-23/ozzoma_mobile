import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constant/routes.dart';
import '../core/services/serveses.dart';



// ignore: camel_case_types
class azooma_controllerrImp extends GetxController {

  gotocardazoomaPage() {
    Get.toNamed(Approutes.cardazooma);
    update();
  }

}
