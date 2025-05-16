import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/sign_in_req.dart';
import 'package:l168/data/model/sign_in_res.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../custom_icons_icons.dart';
import '../../widgets/icon_button_widget.dart';
import '../../widgets/text_button_widget.dart';

T? castOrNull<T>(dynamic x) => x is T ? x : null;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final controllerPhone = TextEditingController();
  final controllerPwd = TextEditingController();
  final _focusPhone = FocusNode();
  final _focusPwd = FocusNode();

  @override
  void initState() {
    storage.getAccessToken().then((value) {
      if (value?.isNotEmpty == true && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => WidgetTree()),
        );
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    controllerPhone.dispose();
    controllerPwd.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        margin: EdgeInsets.only(top: 0),
        color: Colors.white,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: const Image(
                      image: AssetImage('assets/icon/splash.png'),
                      width: 90,
                      height: 90,
                    ),
                  ),
                  const Text(
                    'ចូលក្នុងប្រព័ន្ធ',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'លេខទូរស័ព្ទ:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        width: 180,
                        height: 40,
                        child: TextField(
                          showCursor: false,
                          readOnly: true,
                          controller: controllerPhone,
                          focusNode: _focusPhone,
                          style: TextStyle(fontSize: 20, color: Colors.black),
                          keyboardType: TextInputType.number,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            hintText: 'បញ្ចូលលេខទូរស័ព្ទ',
                            hintStyle: TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                            contentPadding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                            ),
                            constraints: BoxConstraints(maxHeight: 40),
                            counterText: '',
                            filled: true,
                            fillColor: Color(0x77E2C792),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 1.0,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                              borderSide: BorderSide(color: Colors.black26),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'លេខសំងាត់:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 10),
                      SizedBox(
                        width: 180,
                        height: 40,
                        child: TextField(
                          showCursor: false,
                          readOnly: true,
                          controller: controllerPwd,
                          focusNode: _focusPwd,
                          obscureText: true,
                          enableSuggestions: false,
                          autocorrect: false,
                          style: TextStyle(fontSize: 20, color: Colors.black),
                          keyboardType: TextInputType.number,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            hintText: 'បញ្ចូលលេខសំងាត់',
                            hintStyle: TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                            contentPadding: EdgeInsets.only(
                              left: 10,
                              right: 10,
                            ),
                            constraints: BoxConstraints(maxHeight: 40),
                            counterText: '',
                            filled: true,
                            fillColor: Color(0x77E2C792),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                              borderSide: BorderSide(color: Colors.red),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 1.0,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                              borderSide: BorderSide(color: Colors.black26),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 3, right: 3),
              child: StaggeredGrid.count(
                axisDirection: AxisDirection.down,
                crossAxisCount: 3,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
                children: [
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '7',
                      onPressed: () {
                        inputText('7');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '8',
                      onPressed: () {
                        inputText('8');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '9',
                      onPressed: () {
                        inputText('9');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '4',
                      onPressed: () {
                        inputText('4');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '5',
                      onPressed: () {
                        inputText('5');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '6',
                      onPressed: () {
                        inputText('6');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '1',
                      onPressed: () {
                        inputText('1');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '2',
                      onPressed: () {
                        inputText('2');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '3',
                      onPressed: () {
                        inputText('3');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: TextButtonWidget(
                      text: '0',
                      onPressed: () {
                        inputText('0');
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.backspace_fill,
                      onPressed: () {
                        deleteText();
                      },
                    ),
                  ),
                  StaggeredGridTile.count(
                    crossAxisCellCount: 1,
                    mainAxisCellCount: 1,
                    child: IconButtonWidget(
                      icon: CustomIcons.ic_return,
                      onPressed: () {
                        onLoginPressed();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onLoginPressed() {
    if (_focusPhone.hasFocus) {
      _focusPwd.requestFocus();
    }
    if (controllerPwd.text.isEmpty) {
      return;
    }
    publicRestClient
        .login(
          SigInReq(
            username: controllerPhone.text,
            password: controllerPwd.text,
          ),
        )
        .then((res) async {
          if (res.succeed && mounted) {
            final data = SignInRes.fromJson(res.data);
            storage.setAccessToken(data.accessToken);
            storage.setRefreshToken(data.refreshToken);
            storage.setProfile(data.profile);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => WidgetTree()),
            );
          } else {
            setState(() {
              Fluttertoast.showToast(
                msg: res.message,
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0,
              );
            });
          }
        });
  }

  void inputText(String value) {
    if (controllerPhone.text.isEmpty &&
        controllerPwd.text.isEmpty &&
        !_focusPhone.hasFocus &&
        !_focusPwd.hasFocus) {
      _focusPhone.requestFocus();
      controllerPhone.value = TextEditingValue(
        text: value,
        selection: TextSelection.fromPosition(
          TextPosition(offset: value.length),
        ),
      );
    }

    if (_focusPhone.hasFocus) {
      final updatedText = controllerPhone.text + value;
      if (updatedText.length - 1 == 10) {
        return;
      }
      controllerPhone.value = controllerPhone.value.copyWith(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    } else if (_focusPwd.hasFocus) {
      final updatedText = controllerPwd.text + value;
      if (updatedText.length - 1 == 6) {
        return;
      }
      controllerPwd.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.fromPosition(
          TextPosition(offset: updatedText.length),
        ),
      );
    }
  }

  void deleteText() {
    if (_focusPhone.hasFocus) {
      final text = controllerPhone.text;
      if (text.isEmpty) {
        return;
      }
      final updatedText = text.substring(0, text.length - 1);
      controllerPhone.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    } else if (_focusPwd.hasFocus) {
      final text = controllerPwd.text;
      if (text.isEmpty) {
        return;
      }
      final updatedText = text.substring(0, text.length - 1);
      controllerPwd.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    }
  }
}
