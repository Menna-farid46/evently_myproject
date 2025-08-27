import 'package:flutter/material.dart';

class DialogUtils {
  static showLoadingDialog(BuildContext context){
    showDialog(context: context, builder: (context) => AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(child: CircularProgressIndicator(),)
        ],
      ),
    ),);
}
}