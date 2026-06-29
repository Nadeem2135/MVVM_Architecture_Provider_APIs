import 'package:flutter/foundation.dart';
import 'package:mvvm_r_provider/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class UserViewModel with ChangeNotifier {

  // save user
 Future<bool> saveUser(UserModel user) async{
  final SharedPreferences sp = await SharedPreferences.getInstance();
  sp.setString("token", user.token.toString());
  notifyListeners();
  return true;
 }


 // get user
Future<UserModel> getUser()async{
   final SharedPreferences sp = await SharedPreferences.getInstance();
   final String? token = sp.getString("token");

   return UserModel(
     token: token.toString(),
   );
}

// delete user
Future<bool> remove()async{
   final SharedPreferences sp = await SharedPreferences.getInstance();
   sp.remove('token');
   return true;
}


}