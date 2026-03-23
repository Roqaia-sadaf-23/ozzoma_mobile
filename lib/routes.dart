import 'package:get/get.dart';
import 'package:ozzoma_mobile/core/constant/routes.dart';
import 'package:ozzoma_mobile/view/screen/Address/Addaddress.dart' show Addaddress;
import 'package:ozzoma_mobile/view/screen/Auth/Signup.dart';
import 'package:ozzoma_mobile/view/screen/Auth/Success_Sginup.dart' show SuccessSignup;
import 'package:ozzoma_mobile/view/screen/Auth/verfiycodesignup.dart';
import 'package:ozzoma_mobile/view/screen/Azomacard.dart';
import 'package:ozzoma_mobile/view/screen/azooma.dart';

import 'view/screen/OnBording.dart';
import 'view/screen/cardazooma.dart';


List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const OnBoarding()),
   GetPage(name: Approutes.azooma, page: () => const azooma()),
   GetPage(name: Approutes.cardazooma, page: () => const cardazooma()),
   GetPage(name: Approutes.Signup, page:()=>const Signup()),
   GetPage(name: Approutes.VerfiyCodeSginUp, page:()=>const VerfiyCodeSginUp()),
 GetPage(name: Approutes.SuccessSignup, page:()=>const SuccessSignup()),
  GetPage(name: Approutes.Addaddress, page:()=>const Addaddress()),

  GetPage(name: Approutes.Azomacard, page:()=>const Azomacard()),
];

