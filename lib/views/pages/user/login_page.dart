import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/sign_in_req.dart';
import 'package:l168/data/model/sign_in_res.dart';
import 'package:l168/views/widget_tree.dart';
import 'package:fluttertoast/fluttertoast.dart';

T? castOrNull<T>(dynamic x) => x is T ? x : null;
class LoginPage extends StatefulWidget {

  const LoginPage({
    super.key
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerPhone = TextEditingController();
  TextEditingController controllerPwd = TextEditingController();

  @override
  void initState() {
    storage.getAccessToken().then((value) {
      if(value?.isNotEmpty == true && mounted) {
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
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            const Text('L168', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            const Text('ចូលក្នុងប្រព័ន្ធ', style: TextStyle(fontSize: 25)),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text('លេខទូរស័ព្ទ:', style: TextStyle(fontSize: 15)),
                SizedBox(width: 10,),
                SizedBox(
                  width: 180,
                  height: 40,
                  child: TextField(
                    controller: controllerPhone,
                    style: TextStyle(fontSize: 15, color: Colors.black),
                    keyboardType: TextInputType.number,
                    textAlignVertical: TextAlignVertical.center,
                    maxLength: 15,
                    decoration: InputDecoration(
                      hintText: 'បញ្ចូលលេខទូរស័ព្ទ',
                      hintStyle: TextStyle(fontSize: 15, color: Colors.grey),
                      contentPadding: EdgeInsets.all(10),
                      counterText: '',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.white, width: 1.0),
                      ),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text('លេខសំងាត់:', style: TextStyle(fontSize: 15)),
                SizedBox(width: 10,),
                SizedBox(
                  width: 180,
                  height: 40,
                  child: TextField(
                    controller: controllerPwd,
                    style: TextStyle(fontSize: 15, color: Colors.black),
                    keyboardType: TextInputType.number,
                    textAlignVertical: TextAlignVertical.center,
                    maxLength: 6,
                    decoration: InputDecoration(
                      hintText: 'បញ្ចូលលេខសំងាត់',
                      hintStyle: TextStyle(fontSize: 15, color: Colors.grey),
                      contentPadding: EdgeInsets.all(10),
                      counterText: '',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.white, width: 1.0),
                      ),
                    ),
                  ),
                )
              ],
            ),
            FilledButton(onPressed: () {
              onLoginPressed();
            }, child: Text('Login'))
          ],
        ),
      ),
    );
  }

  void onLoginPressed() {

    if (controllerPhone.text.isEmpty && controllerPwd.text.isEmpty) {
      return;
    }
    publicRestClient.login(SigInReq(username: controllerPhone.text, password: controllerPwd.text)).then((res) async {
      if(res.succeed && mounted) {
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
              fontSize: 16.0
          );
        });

      }
    });
  }
}
