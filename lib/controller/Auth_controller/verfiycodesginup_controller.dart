import 'package:get/get.dart';

import '../../core/constant/routes.dart';

abstract class VerfiyCodeSginUpController extends GetxController {
  CheckCode();
  // ignore: non_constant_identifier_names
  GoToSuccesssignupcode();
}

class VerfiyCodeSginUpControllerImp extends VerfiyCodeSginUpController {
  late String code;

  @override
  // ignore: non_constant_identifier_names
  GoToSuccesssignupcode() {
    Get.toNamed(Approutes.SuccessSignup);
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  CheckCode() {}
}
