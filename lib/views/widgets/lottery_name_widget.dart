import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/data/model/result_model.dart';
import 'package:l168/views/widgets/result_key_pad_widget.dart';
import 'package:l168/views/widgets/text_field_widget.dart';

import 'buttons/close_button_widget.dart';


class LotteryNameWidget extends StatefulWidget {

  final LotteryModel model;
  final Function(LotteryModel)? callback;
  const LotteryNameWidget({super.key, required this.model, required this.callback});

  @override
  State<LotteryNameWidget> createState() => _LotteryNameWidgetState();
}

class _LotteryNameWidgetState extends State<LotteryNameWidget> {
  final controller = TextEditingController();
  bool isSavable = false;

  @override
  void initState() {
    controller.text = widget.model.lnm;
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              CloseButtonWidget(),
              Expanded(
                child: Center(
                  child: const Text(
                    'កែឈ្មោះ',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  save();
                },
                child: Text(
                  'រក្សាទុក',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: isSavable? Colors.black : Colors.grey),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: TextField(
            autofocus: true,
            controller: controller,
            style: TextStyle(fontSize: 20, color: Colors.black),
            keyboardType: TextInputType.text,
            textAlignVertical: TextAlignVertical.center,
            textAlign: TextAlign.center,
            maxLength: 5,
            decoration: InputDecoration(
              hintText: '',
              hintStyle: TextStyle(fontSize: 20, color: Colors.grey),
              contentPadding: EdgeInsets.all(0),
              constraints: BoxConstraints(maxHeight: 40),
              counterText: '',
              filled: true,
              fillColor: Color(0x77E2C792),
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
        ),
        SizedBox(height: 20),
      ],
    );
  }

  void save() {
    final o = widget.model;

  }

  void close() {
    Navigator.pop(context);
  }

  bool is2Digit(String text) {
    return text.length == 2;
  }

  bool is3Digit(String text) {
    return text.length == 3;
  }

  void validate() {

  }

}
