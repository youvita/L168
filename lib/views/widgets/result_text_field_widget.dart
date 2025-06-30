import 'package:flutter/material.dart';

class ResultTextFieldWidget extends StatelessWidget {

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hint;

  const ResultTextFieldWidget({super.key, required this.controller, required this.focusNode, required this.hint});

  @override
  Widget build(BuildContext context) {

    return Expanded(
      child: TextField(
        showCursor: false,
        readOnly: true,
        controller: controller,
        focusNode: focusNode,
        style: TextStyle(fontSize: 20, color: Colors.black),
        keyboardType: TextInputType.number,
        textAlignVertical: TextAlignVertical.center,
        textAlign: TextAlign.center,
        maxLength: 5,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontSize: 20, color: Colors.grey),
          contentPadding: EdgeInsets.all(0),
          constraints: BoxConstraints(maxHeight: 40),
          counterText: '',
          filled: false,
          focusColor: Color(0x77FDA602),
          fillColor: Colors.transparent,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(color: Colors.red),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: Colors.white, width: 1.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }
}
