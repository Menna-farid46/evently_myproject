import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomField extends StatefulWidget {
  String hint;
  String prefix;
  TextEditingController controller;
  bool ispassword;
  String? Function(String?) validation;
  TextInputType keyboard;

  CustomField({
    required this.hint,
    required this.prefix,
    required this.controller,
    this.ispassword=false,
    required this.validation,
    required this.keyboard
  });

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  bool isHidden=true;
  @override
  Widget build(BuildContext context) {
    //validation
    return TextFormField(
      keyboardType: widget.keyboard,
      validator: widget.validation,
      controller: widget.controller,
      style: Theme.of(context).textTheme.titleMedium, //user
      obscureText: widget.ispassword?isHidden:false,
      decoration: InputDecoration(
        hintStyle: Theme.of(context).textTheme.titleMedium,

        suffixIcon:widget.ispassword? IconButton(
          onPressed: () {
            setState(() {
              isHidden=!isHidden;
            });
          },
          icon: Icon(isHidden?
            Icons.visibility_off:Icons.visibility,
            color: Theme.of(context).textTheme.titleMedium!.color!,
          ),
        ):null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
        focusedErrorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ) ,
        errorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ) ,
        hintText: widget.hint,
        prefixIconConstraints: BoxConstraints(maxWidth: 60, maxHeight: 60),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SvgPicture.asset(
            widget.prefix,
            width: 36,
            height: 36,
            colorFilter: ColorFilter.mode(
              Theme.of(context).textTheme.titleMedium!.color!,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

//light
