import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/Auth_controller/Signup_controller.dart';
import '../../../core/class/handlingdataview.dart';
import '../../../core/functions/alirtexitapp.dart';
import '../../../core/functions/validationInput.dart';
import '../../widget/Auth/CustomButtonAuth.dart';
import '../../widget/Auth/CustomTextSignupORSignin.dart';
import '../../widget/Auth/CustumTextBodyAuth.dart';
import '../../widget/Auth/CustumTextTitleAuth.dart';
import '../../widget/Auth/CustumTextformAuth.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    // TextEditingController contr = TextEditingController();
    //Get.lazyPut<SignupControllerImp>(() => SignupControllerImp());
    Get.put(SignupControllerImp());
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
      body: WillPopScope(
        onWillPop: () => alirtExitApp(),
        child: GetBuilder<SignupControllerImp>(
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
                        Custumtexttitleauth(texttitle: "ادخل معلوماتك الشخصية ".tr),
                        SizedBox(height: 20),
                        Custumtextbodyauth(
                          text:
                              "إضافة لقب ولاحقة للاسم لكي يظهر عند طباعة اسمك من قبل شخص آخر مثل حضرة السيد(-------)وأولاده المحترمين",
                        ),
                        SizedBox(height: 30),
                        Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.firstname,
                          hinttext: "أدخل اسمك لأول ",
                          labeltext: "اسمك لأول",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),    Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.sacondename,
                          hinttext: " أدخل اسمك الثاني ",
                          labeltext: "اسمك الثاني",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),  Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.thirdname,
                          hinttext: "أدخل اسمك الثالث ",
                          labeltext: "اسمك الثالث",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),  Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "username") ??
                                '';
                          },
                          controller: controller.nickname,
                          hinttext: "أدخل الكنية ",
                          labeltext: "(__ابو)الكنية ",
                          icon: Icons.person_outline,

                          //controller: null,
                        ),
                        SizedBox(height: 10),
                        Custumtextformauth(
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "email") ?? '';
                          },

                          controller: controller.email,
                          hinttext: "أدخل البريد لإلكتروني",
                          labeltext: " البريد لإلكتروني",
                          icon: Icons.email_outlined,

                          //controller: null,
                        ),
                        SizedBox(height: 10),
                        Custumtextformauth(
                          isnumber: true,
                          valid: (value) {
                            return ValdatioInput(value!, 3, 20, "phone") ?? '';
                          },
                          controller: controller.phone,
                          hinttext: "أدخل رقمك",
                          labeltext: "رقمك",
                          icon: Icons.phone_android_outlined,

                          //controller: null,
                        ),
                        SizedBox(height: 10),
                        Custumtextformauth(
                          obscureText: controller.isPasswordVisible,
                          ontapicon: () {
                            controller.showpassword();
                          },
                          isnumber: false,
                          valid: (value) {
                            return ValdatioInput(value!, 6, 20, "password") ??
                                '';
                          },
                          controller: controller.password,
                          hinttext: "ادخل رقم المرور",
                          labeltext: "رقم المرور",
                          icon:
                              controller.isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,

                          //controller: null,
                        ),

                        CustomButtonAuth(
                          text: " اشتراك",
                          onPressed: () {
                            controller.GoToSgnUp();
                            // Get.toNamed(AppRoute.home);
                          },
                        ),

                        SizedBox(height: 10),
                     /*    Customtextsignuporsignin(
                          textone: " لديك حساب?",
                          texttwo: "تسجيل دخول",
                          onTap: () {
                            controller.GoToSgnIn();
                          },
                        ), */
                      ],
                    ),
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
