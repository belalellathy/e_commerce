
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UIutils  {
  static void showloading(BuildContext context)=>showDialog(
    context: context, 
    barrierDismissible: false,
    builder: (_)=>PopScope(
      canPop: false,
      child: AlertDialog(
        content: SizedBox(
          height: MediaQuery.of(context).size.height*0.2,
          child: const Column(
            children: [
              CircularProgressIndicator()
            ],
          ),
        ),


    ))
    );
    static void hideloading(BuildContext context)=>Navigator.of(context).pop();
    static void showmessage(String message, Color color)=>Fluttertoast.showToast(
      msg: message,
      backgroundColor:color,
      toastLength:  Toast.LENGTH_LONG
      );
  
  }
