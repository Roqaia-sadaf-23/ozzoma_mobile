import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/Address/Addaddress_controller.dart';
import '../../../controller/Auth_controller/Signup_controller.dart';
import '../../../core/class/handlingdataview.dart';
import '../../../core/functions/alirtexitapp.dart';
import '../../../core/functions/validationInput.dart';
import '../../widget/Auth/CustomButtonAuth.dart';
import '../../widget/Auth/CustomTextSignupORSignin.dart';
import '../../widget/Auth/CustumTextBodyAuth.dart';
import '../../widget/Auth/CustumTextTitleAuth.dart';
import '../../widget/Auth/CustumTextformAuth.dart';

class Addaddress extends StatelessWidget {
  const Addaddress({super.key});

  @override
  Widget build(BuildContext context) {
 
  Get.put(Addaddress_controllerIMP());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 250, 248, 248),
        elevation: 0.0,
        centerTitle: true,
        title: Text(
          ' الإشتراك',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: Colors.grey),
        ),
      ),
      // ignore: deprecated_member_use
      body: GetBuilder<Addaddress_controllerIMP>(
          builder:
              (controller) => Handlingdataview(
                statusRecuest: controller.statusRecuest,
                widget: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 30,
                  ),

                  child: Form(
                    key: controller.formstate,
                    child: ListView(
                      children: [
                        //Logoauth(),

                        //  crossAxisAlignment: CrossAxisAlignment.start,
                        Custumtexttitleauth(texttitle: "ادخل معلومات عنوانك ".tr),
                        SizedBox(height: 20),
                        Custumtextbodyauth(
                          text:
                             "وين بتحب توصلك بطاقة الدعوة : *يفضل إدخال عنوان بيتك"
                        ),
                        SizedBox(height: 30),
                        Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.city,
                          hinttext:  "أدخل اسم المدينه",
                          labeltext:" المدينه",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),    Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.province,
                          hinttext: " أدخل إسم المنطقة",
                          labeltext: "المنطقة",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),  Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.district,
                          hinttext: "ادخل اسم الحي",
                          labeltext: "الحي",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),  Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.street,
                          hinttext: "ادخل اسم الشارع",
                          labeltext: "الشارع",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),  Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.fullyaddress,
                          hinttext:"ادخل عنوانك كامل",
                          labeltext: "العنوان",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),
                       
                        CustomButtonAuth(
                          text: "حدد موقعك على الخريطة",
                          onPressed: () {
                           // controller.();
                            // Get.toNamed(AppRoute.home);
                          },
                        ),

                        CustomButtonAuth(
                          text: " إنهاء",
                          onPressed: () {
                            controller.gotoazomacardpage();
                            // Get.toNamed(AppRoute.home);
                          },
                        ),

                        SizedBox(height: 10),
                        
                      ],
                    ),
                  ),
                ),
              ),
      )
    );
  }
}
