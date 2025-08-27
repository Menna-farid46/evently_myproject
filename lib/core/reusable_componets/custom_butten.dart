import 'package:evently_project/core/resources/ColorsManager.dart';
import 'package:flutter/material.dart';

class CustomButten extends StatelessWidget {
  String title;
  void Function() onClick;

  CustomButten(this.title, this.onClick);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

      onPressed: onClick,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 16),
        backgroundColor: ColorsManager.primarycolor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
