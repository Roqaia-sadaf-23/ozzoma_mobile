import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozzoma_mobile/core/constant/colors.dart';
import 'package:ozzoma_mobile/core/constant/imagesassent.dart';

import '../../controller/cardazooma_controller.dart';

class cardazooma extends StatelessWidget {
  const cardazooma({super.key});

  @override
  Widget build(BuildContext context) {
    cardazooma_controllerrImp controller = Get.put(cardazooma_controllerrImp());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 40),
        child: ListView(
          children: [
            Column(
              children: [
                Text(
                  "بطاقة الدعوة",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 116, 50, 50),
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "عشان توصلك الدعوة اسرع وتوصلك باسمك الشخصي ",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 203, 46, 46),
                    fontSize: 30,
                  ),
                  textAlign: TextAlign.center,
                ),

                Image.asset(
                  Appimagesassent.cart,
                  width: 200,
                  height: 200,
                  fit: BoxFit.fill,
                ),

                Container(height: 60),

                Text(
                  "...لازم تعبي بياناتك الصحيحة في الخطوات الجاية  ",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 203, 46, 46),
                    fontSize: 30,
                  ),
                  textAlign: TextAlign.center,
                ),

                Container(height: 60),
                MaterialButton(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 100,
                    vertical: 10,
                  ),
                  onPressed: () {controller.gotosubsecribePage();},
                  color: Appcolor.primarycolor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "نبدأ من هنا ",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
