import 'package:flutter/material.dart';
import 'package:mvvm_r_provider/utils/routes/routes_name.dart';
import 'package:mvvm_r_provider/view/Home.dart';
import 'package:mvvm_r_provider/view/Login.dart';
import 'package:mvvm_r_provider/view/SignUp.dart';
import 'package:mvvm_r_provider/view/Splash.dart';

class Routes {

  static MaterialPageRoute generateRoute(RouteSettings settings){
    switch(settings.name)
        {

      case RoutesName.home:
        return MaterialPageRoute(builder: (BuildContext context) => HomeScreen());

      case RoutesName.login:
        return MaterialPageRoute(builder: (BuildContext context) => LoginScreen());

      case RoutesName.signup:
        return MaterialPageRoute(builder: (BuildContext context) => SignUpScreen());

      case RoutesName.splash:
        return MaterialPageRoute(builder: (BuildContext context) => SplashScreen());

        default:
          return MaterialPageRoute(builder: (_){
            return Scaffold(
              body: Center(
                child: Text("No Routes Defined"),
              ),
            );
          });

    }
  }

}

