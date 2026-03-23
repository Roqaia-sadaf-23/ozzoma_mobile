import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../constant/routes.dart';
import '../services/serveses.dart';

class MyMiddleWare extends GetMiddleware {
  int? get priority => 1;

  Myservices myservices = Get.find();
  @override
  RouteSettings? redirect(String? route) {
     if (myservices.sharedPreferences.getString("step") == "2") {
      return const RouteSettings(name: Approutes.Homepage);
    }
    if (myservices.sharedPreferences.getString("step") == "1") {
      return const RouteSettings(name: Approutes.OnBoarding);
    }
    return null;
  }
}
