import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:mvvm_r_provider/model/user_model.dart';
import 'package:mvvm_r_provider/repository/auth_repository.dart';
import 'package:mvvm_r_provider/utils/routes/routes_name.dart';
import 'package:mvvm_r_provider/utils/utils.dart';
import 'package:mvvm_r_provider/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class AuthViewModel with ChangeNotifier{

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value){
    _loading = value;
    notifyListeners();
  }

  bool _signuploading = false;
  bool get signuploading => _signuploading;

  setsignupLoading(bool value){
    _signuploading = value;
    notifyListeners();
  }

  final _myRepo = AuthRepository();

  Future<void> loginApi(dynamic data, BuildContext context) async{
    setLoading(true);
    _myRepo.loginApi(data).then((value){
      if (kDebugMode) {
        setLoading(false);

        final uP = Provider.of<UserViewModel>(context, listen: false);
        uP.saveUser(
          UserModel(
            token: value['token'].toString()
          )
        );

        Utils.flushBarErrorMessage("Login Successfull", context);
        Navigator.pushNamed(context, RoutesName.home);
        print(value.toString());
      }
    }).onError((error, stackTrace){
      if (kDebugMode) {
        setLoading(false);
        Utils.flushBarErrorMessage(error.toString(), context);
        print(error.toString());
      }
    });
  }



  Future<void> registerApi(dynamic data, BuildContext context) async{
    setsignupLoading(true);
    _myRepo.registerApi(data).then((value){
      if (kDebugMode) {
        setsignupLoading(false);
        Utils.flushBarErrorMessage("SignUP Successful", context);
        print(value.toString());
      }
    }).onError((error, stackTrace){
      if (kDebugMode) {
        setsignupLoading(false);
        Utils.flushBarErrorMessage(error.toString(), context);
        print(error.toString());
      }
    });
  }

}