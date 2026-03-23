import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ozzoma_mobile/Bindings/initialBinding.dart';
import 'package:ozzoma_mobile/core/localization/changelocal.dart' show localController;
import 'package:ozzoma_mobile/core/services/serveses.dart';
import 'package:ozzoma_mobile/routes.dart';
import 'package:ozzoma_mobile/view/screen/Auth/verfiycodesignup.dart';

void main() async{ 
   WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
 
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    localController controllerlang = Get.put(localController());



    return GetMaterialApp(
   // translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // locale: controllerlang.languege,
      theme: controllerlang.Apptheme, 

       initialBinding: initialBinding(),  

      // theme:
      //home: Productdetails(),
      //routes: routes,.3
     
     getPages: routes, 
    //home:VerfiyCodeSginUp(),
    );
    
  }
}
