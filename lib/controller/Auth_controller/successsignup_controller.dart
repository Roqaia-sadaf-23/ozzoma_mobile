import 'package:get/get.dart';

import '../../core/constant/routes.dart';



abstract class SuccessSignUpController extends GetxController {
  void gotoAddAddres();
}

class SuccessSignUpControllerImp extends SuccessSignUpController {
  @override
  // ignore: non_constant_identifier_names
  gotoAddAddres() {
   Get.toNamed(Approutes.Addaddress);
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
