import 'package:flutter/material.dart';
import 'package:mvvm_r_provider/utils/routes/routes.dart';
import 'package:mvvm_r_provider/utils/routes/routes_name.dart';
import 'package:mvvm_r_provider/view/Login.dart';
import 'package:mvvm_r_provider/view_model/auth_view_model.dart';
import 'package:mvvm_r_provider/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthViewModel()),
          ChangeNotifierProvider(create: (_) => UserViewModel()),
        ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Flutter MVVM APIs Provider",
          theme: ThemeData(
              primarySwatch: Colors.deepPurple
          ),
          initialRoute: RoutesName.splash,
          onGenerateRoute: Routes.generateRoute
      ),
    );
  }
}
