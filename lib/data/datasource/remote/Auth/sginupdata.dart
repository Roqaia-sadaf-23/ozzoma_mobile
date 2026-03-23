
import '../../../../core/class/crud.dart';
import '../../../../core/constant/Applinkapi.dart';

class sginup_data {
  crud _crud = crud();

  sginup_data(this._crud);

  postDatauser(
    String firstname,
  String sacondename,
  String thirdname,
 String nickname,
    String email,
    String phone,
    String password,
  ) async {
    var response = await _crud.postData(Applinkapi.adduser, {
      "firstname": firstname,
       "sacondename": sacondename,
        "thirdname": thirdname,
         "nickname": nickname,
      "email": email,
      "phone": phone,
      "password": password,
    });
    print("===================  data $response");
    // التعامل مع الاستجابة
    return response.fold((L) => L, (R) => R);
  }
}
