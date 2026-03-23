import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/Auth_controller/successsignup_controller.dart';
import '../../../core/constant/colors.dart';
import '../../widget/Auth/CustomButtonAuth.dart';


class SuccessSignup extends StatefulWidget {
  const SuccessSignup({super.key});

  @override
  State<SuccessSignup> createState() => _SuccessSginupState();
}

class _SuccessSginupState extends State<SuccessSignup> {
  @override
  Widget build(BuildContext context) {
    SuccessSignUpControllerImp controller = Get.put(
      SuccessSignUpControllerImp(),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 250, 248, 248),
        elevation: 0.0,
        centerTitle: true,
        title: Text(
          'تم ',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: Colors.grey),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 200,
                    color: Appcolor.primarycolor,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "تهانينا ",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Appcolor.black),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "تم إنهاء اشتراكك بنجاح  ",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Appcolor.black),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              width: double.infinity,
              child: CustomButtonAuth(
                text: "أضف عنوانك ",
                onPressed: () {
                  controller.gotoAddAddres();
                },
              ),
            ),Container(
              width: double.infinity,
              child: CustomButtonAuth(
                text: "بعدين ",
                onPressed: () {
                  //controller.GoToLogin();
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
