import 'package:flutter/material.dart';
import 'package:l168/data/model/result_model.dart';
import 'package:l168/views/widgets/result_key_pad_widget.dart';
import 'package:l168/views/widgets/result_text_field_widget.dart';

import '../../data/di/app_module.dart';


class ResultMultiInputWidget extends StatefulWidget {

  final ResultModel model;
  final Function(ResultModel)? callback;

  const ResultMultiInputWidget({super.key, required this.model, this.callback});

  @override
  State<ResultMultiInputWidget> createState() => _ResultMultiInputWidgetState();
}

class _ResultMultiInputWidgetState extends State<ResultMultiInputWidget> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();
  final controller4 = TextEditingController();
  final controller5 = TextEditingController();
  final controller6 = TextEditingController();
  final controller7 = TextEditingController();
  final _focus1 = FocusNode();
  final _focus2 = FocusNode();
  final _focus3 = FocusNode();
  final _focus4 = FocusNode();
  final _focus5 = FocusNode();
  final _focus6 = FocusNode();
  final _focus7 = FocusNode();
  bool isSavable = false;

  @override
  void initState() {
    final digit2s = widget.model.digit2?.split(',')??[];
    final digit3s = widget.model.digit3?.split(',')??[];
    controller1.text = digit2s.elementAtOrNull(0)??'';
    controller2.text = digit2s.elementAtOrNull(1)??'';
    controller3.text = digit2s.elementAtOrNull(2)??'';
    controller4.text = digit2s.elementAtOrNull(3)??'';
    controller5.text = digit3s.elementAtOrNull(0)??'';
    controller6.text = digit3s.elementAtOrNull(1)??'';
    controller7.text = digit3s.elementAtOrNull(2)??'';
    super.initState();
  }

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
    controller3.dispose();
    controller4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 0),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    close();
                  },
                  icon: Image(
                    image: AssetImage('assets/icon/close.png'),
                    fit: BoxFit.cover,
                    height: 40,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: const Text(
                      'VN01:10',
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
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              spacing: 2,
              children: [
                Text(
                  widget.model.cnm,
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ResultTextFieldWidget(
                            controller: controller1,
                            focusNode: _focus1,
                            hint: '**',
                          ),
                          ResultTextFieldWidget(
                            controller: controller2,
                            focusNode: _focus2,
                            hint: '**',
                          ),
                          ResultTextFieldWidget(
                            controller: controller3,
                            focusNode: _focus3,
                            hint: '**',
                          ),
                          ResultTextFieldWidget(
                            controller: controller4,
                            focusNode: _focus4,
                            hint: '**',
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          ResultTextFieldWidget(
                            controller: controller5,
                            focusNode: _focus5,
                            hint: '***',
                          ),
                          ResultTextFieldWidget(
                            controller: controller6,
                            focusNode: _focus6,
                            hint: '***',
                          ),
                          ResultTextFieldWidget(
                            controller: controller7,
                            focusNode: _focus7,
                            hint: '***',
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          ResultKeypadWidget(onPressed: (p0) {
            if (p0 == null) {
              deleteText();
            } else {
              inputText(p0);
            }
          },),
        ],
      ),
    );
  }

  void save() {
    final o = widget.model;
    o.digit2 = '${controller1.text},${controller2.text},${controller3.text},${controller4.text}';
    o.digit3 = '${controller5.text},${controller6.text},${controller7.text}';
    if(isSavable) {
      restClient.updateResult(o).then((value) {
        o.crid = value.data;
        widget.callback!(o);
        close();
      },);
    }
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
    setState(() {
      isSavable = is2Digit(controller1.text) && is2Digit(controller2.text) && is2Digit(controller3.text) && is2Digit(controller4.text)
          && is3Digit(controller5.text) && is3Digit(controller6.text) && is3Digit(controller7.text);
    });
  }

  void cal(TextEditingController c1, FocusNode focus, String value, int digit) {
    final updatedText = c1.text + value;
    if (c1.text.length == digit) {
      focus.requestFocus();
      return;
    }
    c1.value = c1.value.copyWith(
      text: updatedText,
      selection: TextSelection.collapsed(offset: updatedText.length),
    );
    if (updatedText.length == digit) {
      focus.requestFocus();
    }
    validate();
  }


  void inputText(String value) {
    if (controller1.text.isEmpty &&
        controller2.text.isEmpty &&
        !_focus1.hasFocus) {
      _focus1.requestFocus();
      controller1.value = TextEditingValue(
        text: value,
        selection: TextSelection.fromPosition(
          TextPosition(offset: value.length),
        ),
      );
    }

    if (_focus1.hasFocus) {
      cal(controller1, _focus2, value, 2);
    } else if (_focus2.hasFocus) {
      cal(controller2, _focus3, value, 2);
    } else if (_focus3.hasFocus) {
      cal(controller3, _focus4, value, 2);
    } else if (_focus4.hasFocus) {
      cal(controller4, _focus5, value, 2);
    } else if (_focus5.hasFocus) {
      cal(controller5, _focus6, value, 3);
    } else if (_focus6.hasFocus) {
      cal(controller6, _focus7, value, 3);
    } else if (_focus7.hasFocus) {
      cal(controller7, _focus7, value, 3);
    }
  }

  void deleteText() {
    if (_focus1.hasFocus) {
      _deleteText(controller1, _focus1);
    } else if (_focus2.hasFocus) {
      _deleteText(controller2, _focus1);
    } else if (_focus3.hasFocus) {
      _deleteText(controller3, _focus2);
    } else if (_focus4.hasFocus) {
      _deleteText(controller4, _focus3);
    } else if (_focus5.hasFocus) {
      _deleteText(controller5, _focus4);
    } else if (_focus6.hasFocus) {
      _deleteText(controller6, _focus5);
    } else if (_focus7.hasFocus) {
      _deleteText(controller7, _focus6);
    }
    validate();
  }

  void _deleteText(TextEditingController c, FocusNode f) {
    final text = c.text;
    if (text.isEmpty) {
      return;
    }
    final updatedText = text.substring(0, text.length - 1);
    c.value = TextEditingValue(
      text: updatedText,
      selection: TextSelection.collapsed(offset: updatedText.length),
    );
    if(c.text.isEmpty) {
      f.requestFocus();
    }
  }
}
