import 'package:flutter/material.dart';
import '/controller/onboarding_controller.dart';
import '../widget/onboarding/cusomslider.dart';
import '../widget/onboarding/custombutton.dart';
import '../widget/onboarding/customdotcontroller.dart';
import 'package:get/get.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    print("OnBoarding page loaded for tesstt@@");
    Get.put(onboardingControllerImp());

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text('الرئيسية ')),
        // backgroundColor: const Color.fromARGB(255, 131, 131, 247),
      ),
      endDrawer: Drawer(
  child: ListView(children: [
    ListTile(
      leading: Icon(Icons.home),
      title: Text("الرئسية"),
      onTap: () {},
    ), ListTile(
      leading: Icon(Icons.add_card_rounded),
      title: Text("المنشورات"),
      onTap: () {},
    ), ListTile(
      leading: Icon(Icons.add_call),
      title: Text("اتصل بينا"),
      onTap: () {},
    ), ListTile(
      leading: Icon(Icons.design_services),
      title: Text("خدمات"),
      onTap: () {},
    ),
  ],),
),
   
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: CusomSlideronboarding()),

            Expanded(
              child: Column(
                children: const [
                  Spacer(flex: 1),
                  Customdotcontrolleronboarding(),
                  //Spacer(flex: 1),
                  Custombuttononboarding(),
                  Spacer(flex: 1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
