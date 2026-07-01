import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';


class Utils {

  static double averageRating(List<int> rating){
    var avgRating = 0;
    for (int i = 0; i < rating.length; i++)
    {
      avgRating = avgRating + rating[i];
    }
    return double.parse((avgRating/rating.length).toStringAsFixed(1));
  }




  // Toastmessage
  static toastmessage(String message){
    Fluttertoast.showToast(msg: message);
  }


  // Flushbar
  static void flushBarErrorMessage(String message, BuildContext context)
  {
    showFlushbar(
        context: context,
        flushbar: Flushbar(
          message: message,
          flushbarPosition: FlushbarPosition.TOP,
          duration: Duration(seconds: 3),
          backgroundColor: Colors.black,
          forwardAnimationCurve: Curves.decelerate,
          reverseAnimationCurve: Curves.easeInOut,
          margin: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
          padding: EdgeInsets.all(15),
          positionOffset: 30,
          borderRadius: BorderRadius.circular(30),
          icon: Icon(Icons.error, size: 20, color: Colors.white),
        )..show(context),
    );
  }

  static snakBar(String message, BuildContext context){
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text(message)),
          backgroundColor: Colors.red,

        ),
    );
  }


}