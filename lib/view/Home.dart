import 'package:flutter/material.dart';
import 'package:mvvm_r_provider/res/components/MaterialBtn.dart';
import 'package:mvvm_r_provider/utils/routes/routes_name.dart';
import 'package:mvvm_r_provider/utils/utils.dart';
import 'package:mvvm_r_provider/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {

    final spProvider = Provider.of<UserViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Home', style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Center(child: InkWell(
            onTap: (){
              Utils.snakBar("No Internet Connection", context);
            },
              child: Text("HOME", style: TextStyle(fontSize: 25),),
          ),
          ),
          SizedBox(height: 20,),
          Materialbtn(title: "Logout", onpres: (){
            spProvider.remove();
            Navigator.pushNamed(context, RoutesName.login);
          }, height: 50, width: 150,),
        ],
      ),
    );
  }
}