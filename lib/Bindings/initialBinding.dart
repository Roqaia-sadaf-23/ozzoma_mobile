// ignore: file_names
import 'package:get/get.dart';
import '../core/class/crud.dart';

// ignore: camel_case_types
class initialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(crud());
  }
}
