import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ozzoma_mobile/core/constant/imagesassent.dart' show Appimagesassent;

import '../../core/constant/colors.dart';

class Azomacard extends StatelessWidget {
  const Azomacard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: 
Container(
  padding: EdgeInsets.only(top: 40)
  ,child: ListView(
  children: [
    Column(
      children: [
    
  Text("مبرووك" ,style:TextStyle(color: const Color.fromARGB(255, 116, 50, 50),fontSize: 50,fontWeight: FontWeight.bold),),
  

Container(height: 60,),
     
     Text("صار الك بيانات كاملة لتوصيل دعوات الافراح لبيتك",style:TextStyle(color: const Color.fromARGB(255, 203, 46, 46),fontSize:20,)),

Container(height: 60,),
  Image.asset(Appimagesassent.cardazooma,),
  Container(height: 80,),     
  Text("اذا  كانت بياناتك ناقصة او لم تكتمل بإمكانك الاتمام داخل الموقع",style:TextStyle(color: const Color.fromARGB(255, 29, 27, 27),fontSize:15,)),
  Container(height: 80,),     

MaterialButton(
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
        onPressed: () {
      //  controller.gotocardazoomaPage();
     // Get.off(page)
        },
        color: Appcolor.primarycolor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Text(
          'إغلاق',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    ],),
  ],
)
,)



    );
  }
}