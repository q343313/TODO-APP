


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController?controller;
  final TextInputType textInputType;
  final String hint;
  final String label;
  final Icon?prefficicon;
  final IconButton?suffixicon;
  final bool obstractext ;
  final int?lenght;
  final int line;
  final  Function(String)? onChanged;
  final String? Function(String?)? validator;
  final Function()? onTap;
  const CustomTextfield({
    super.key,
    this.textInputType = TextInputType.text,
    this.controller,
    this.hint = "",
    this.label = "",
    this.suffixicon,
    this.lenght ,
    this.obstractext =false,
    this.line = 1,
    this.prefficicon,
    this.onChanged,
    this.validator,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(fontFamily: "body_c",fontSize: 12),
      controller: controller,
      obscureText: obstractext,
      onChanged: onChanged,
      validator:validator ,
      keyboardType: textInputType,
      onTap: onTap,
      minLines: 1,
      maxLines: line,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.blue)
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.blue)
          ),
          label: Text(label,style: TextStyle(fontFamily: "title",fontSize: 12),),
          hintText: hint,
          hintStyle: TextStyle(fontFamily: "title",fontSize: 12),
          prefixIcon: prefficicon,
          suffixIcon: suffixicon
      ),
    );
  }
}