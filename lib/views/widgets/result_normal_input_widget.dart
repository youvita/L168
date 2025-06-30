import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/result_model.dart';
import 'package:l168/views/widgets/result_key_pad_widget.dart';
import 'package:l168/views/widgets/text_field_widget.dart';


class ResultNormalInputWidget extends StatefulWidget {

  final ResultModel model;
  final Function(ResultModel)? callback;
  const ResultNormalInputWidget({super.key, required this.model, required this.callback});

  @override
  State<ResultNormalInputWidget> createState() => _ResultNormalInputWidgetState();
}

class _ResultNormalInputWidgetState extends State<ResultNormalInputWidget> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final _focus1 = FocusNode();
  final _focus2 = FocusNode();
  bool isSavable = false;

  @override
  void initState() {
    controller1.text = widget.model.digit2??'';
    controller2.text = widget.model.digit3??'';
    super.initState();
  }

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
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
              spacing: 10,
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
                TextFieldWidget(
                  controller: controller1,
                  focusNode: _focus1,
                ),
                TextFieldWidget(
                  controller: controller2,
                  focusNode: _focus2,
                ),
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
    o.digit2 = controller1.text;
    o.digit3 = controller2.text;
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
      isSavable = is2Digit(controller1.text) && is3Digit(controller2.text);
    });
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
      final updatedText = controller1.text + value;
      if (updatedText.length - 1 == 2) {
        return;
      }
      controller1.value = controller1.value.copyWith(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
      if (updatedText.length == 2) {
        _focus2.requestFocus();
      }
    } else if (_focus2.hasFocus) {
      final updatedText = controller2.text + value;
      if (updatedText.length - 1 == 3) {
        return;
      }
      controller2.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.fromPosition(
          TextPosition(offset: updatedText.length),
        ),
      );
    }
    validate();
  }

  void deleteText() {
    if (_focus1.hasFocus) {
      final text = controller1.text;
      if (text.isEmpty) {
        return;
      }
      final updatedText = text.substring(0, text.length - 1);
      controller1.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    } else if (_focus2.hasFocus) {
      final text = controller2.text;
      if (text.isEmpty) {
        return;
      }
      final updatedText = text.substring(0, text.length - 1);
      controller2.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    }
    validate();
  }

}
