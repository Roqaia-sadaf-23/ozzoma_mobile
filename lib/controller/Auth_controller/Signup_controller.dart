import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' as FirebaseAuth;


import '../../core/class/StatusRecuest.dart';
import '../../core/constant/routes.dart';
import '../../data/datasource/remote/Auth/sginupdata.dart';

abstract class SignupController extends GetxController {
  GoToSgnUp();
  GoToSgnIn();
}

class SignupControllerImp extends SignupController {
  final GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController firstname;
    late TextEditingController sacondename;
  late TextEditingController thirdname;
  late TextEditingController nickname
;

  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

  List data = [];
  late sginup_data sginupData;

  StatusRecuest statusRecuest = StatusRecuest.none;
  bool isPasswordVisible = true;
  showpassword() {
    isPasswordVisible = isPasswordVisible == false ? true : false;
    update();
  }

  @override
  GoToSgnUp() async {

          Get.offNamed(Approutes.VerfiyCodeSginUp);
         statusRecuest = StatusRecuest.success;
 /*    var formdata = formstate.currentState;
    if (formdata!.validate()) {
      statusRecuest = StatusRecuest.loading;
      update();
      var response = await sginupData.postDatauser(
        firstname.text,
         sacondename.text,
         thirdname.text,
           nickname.text,
        email.text,
        phone.text,
        password.text,
      );
      print("=================== sginup controller $response");

      statusRecuest = handlingData(response);
      if (statusRecuest == StatusRecuest.success) {
        // data.addAll(response);
       // Get.offNamed(Approutes.VarfiyCodeSginUp);
      } else {
        Get.defaultDialog(
          title: "خطأ",
          middleText: "لإدخال غير صحيح ,الرجاء إعادة المحاولة ",
          /* confirm: ElevatedButton(
            onPressed: () {
              Get.back();
            },
            child: Text("OK"),
          ), */
        );
      }
      update();
    } else {
      print("not valid");
    } */


  } 

  @override
  GoToSgnIn() {
   Get.offNamed(Approutes.login);
  }

  @override
  void onInit() {
    firstname = TextEditingController();
     sacondename = TextEditingController(); thirdname = TextEditingController(); nickname = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    sginupData = sginup_data(Get.find());
    super.onInit();
  }

  @override
  void dispose() {
    firstname.dispose();
    sacondename.dispose();
    thirdname.dispose();
    nickname.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }
}
