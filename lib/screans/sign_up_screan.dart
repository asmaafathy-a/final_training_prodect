import 'package:final_project/constants.dart';
import 'package:final_project/helper/show_snack_bar.dart';
import 'package:final_project/screans/login_screan.dart';
import 'package:final_project/widgets/custom_button.dart';
import 'package:final_project/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUpScrean extends StatefulWidget {
  SignUpScrean({super.key});

  @override
  State<SignUpScrean> createState() => _SignUpScreanState();
}

class _SignUpScreanState extends State<SignUpScrean> {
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
                  'SIGN UP',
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
                        await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: email!,
                              password: password!,
                            );
                        showSnackBar(context, 'user created', Colors.green);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          showSnackBar(context, 'weak password', Colors.red);
                        } else if (e.code == 'email-already-in-use') {
                          showSnackBar(
                            context,
                            'email already in use',
                            Colors.red,
                          );
                        }
                      }
                      isload = false;
                      setState(() {});
                    }
                  },
                  textButton: 'Sign Up',
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account?'),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScrean(),
                          ),
                        );
                      },
                      child: Text(
                        ' Login',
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
