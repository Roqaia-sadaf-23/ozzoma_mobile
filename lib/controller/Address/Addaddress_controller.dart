import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozzoma_mobile/core/constant/routes.dart';

import '../../core/class/StatusRecuest.dart';

class Addaddress_controllerIMP extends GetxController{
  final GlobalKey<FormState> formstate = GlobalKey<FormState>();
 StatusRecuest statusRecuest = StatusRecuest.none;
  late TextEditingController city;
    late TextEditingController province;
  late TextEditingController street;
  late TextEditingController district;
    late TextEditingController fullyaddress;
gotoazomacardpage(){
  Get.toNamed(Approutes.Azomacard);
}
@override
  void onInit() {
  city=TextEditingController();
  province=TextEditingController();
  street=TextEditingController();
  district=TextEditingController();
  fullyaddress=TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
  city.dispose();
  province.dispose();
  street.dispose();
  district.dispose();
  fullyaddress.dispose();
    super.dispose();
  }
}