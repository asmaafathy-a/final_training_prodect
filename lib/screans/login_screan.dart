import 'package:final_project/constants.dart';
import 'package:final_project/helper/show_snack_bar.dart';
import 'package:final_project/screans/home_screan.dart';

import 'package:final_project/screans/sign_up_screan.dart';
import 'package:final_project/widgets/custom_button.dart';
import 'package:final_project/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginScrean extends StatefulWidget {
  LoginScrean({super.key});

  @override
  State<LoginScrean> createState() => _LoginScreanState();
}

class _LoginScreanState extends State<LoginScrean> {
  String? email;

  String? password;
  bool isload = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isload,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: 80),
                Text(
                  'LOGIN',
                  style: TextStyle(color: Colors.white, fontSize: 30),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) => email = data,
                  hintText: 'Email',
                  fixIcon: Icon(Icons.email),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) => password = data,
                  hintText: 'Password',
                  fixIcon: Icon(Icons.lock),
                ),
                SizedBox(height: 20),
                CustomButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      isload = true;
                      setState(() {});
                      try {
                        await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: email!,
                          password: password!,
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScrean()),
                        );
                        showSnackBar(
                          context,
                          'login successfully',
                          Colors.green,
                        );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          showSnackBar(context, 'user not found', Colors.red);
                        } else if (e.code == 'wrong-password') {
                          showSnackBar(context, 'wrong password', Colors.red);
                        }
                      }
                      isload = false;
                      setState(() {});
                    }
                  },
                  textButton: 'Login',
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Don\'t have an account?'),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpScrean(),
                          ),
                        );
                      },
                      child: Text(
                        ' Sign Up',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
