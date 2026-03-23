import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozzoma_mobile/controller/azooma_controller.dart';
import 'package:ozzoma_mobile/core/constant/colors.dart';
import 'package:ozzoma_mobile/core/constant/imagesassent.dart';

class azooma extends StatelessWidget {
  const azooma({super.key});

  @override
  Widget build(BuildContext context) {
    azooma_controllerrImp controller=Get.put(azooma_controllerrImp());
    return Scaffold(
body: 
Container(
  padding: EdgeInsets.only(top: 40)
  ,child: ListView(
  children: [
    Column(
      children: [
    
    //Text("ماهو عزومة ؟",style:TextStyle(color: const Color.fromARGB(255, 116, 50, 50),fontSize: 50,fontWeight: FontWeight.bold),),
     
    Image.asset(Appimagesassent.bride1,),

Container(height: 60,),
     
     Text("عزومة صنع ليخلي مناسباتك أسهل ",style:TextStyle(color: const Color.fromARGB(255, 203, 46, 46),fontSize: 30,)),

Container(height: 60,),
MaterialButton(
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
        onPressed: () {
        controller.gotocardazoomaPage();
        },
        color: Appcolor.primarycolor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Text(
          'تابع',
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