// ignore_for_file: prefer_const_constructors, unused_local_variable, avoid_print

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/widgets/Custom_butom.dart';
import 'package:scholar_chat/widgets/Custom_text_field.dart';

// ignore: use_key_in_widget_constructors, must_be_immutable
class RegistrationView extends StatefulWidget {
  static String id = 'RegistrationView';

  @override
  _RegistrationViewState createState() => _RegistrationViewState();
}

class _RegistrationViewState extends State<RegistrationView> {
  String? email;
  String? password;
  bool isLoading = false;
  GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPraimiryColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: formkey,
            child: ListView(
              children: [
                SizedBox(height: 100),
                Image.asset(
                  'assets/images/scholar.png',
                  height: 100,
                ),
                Text(
                  "scholar chat",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 80),
      
               
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Register',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
      
                SizedBox(height: 10),
      
                
                CustomTextField(
                  hintText: 'Enter your email',
                  labelText: 'Email',
                  onChanged: (data) {
                    email = data;
                  },
                ),
      
                CustomTextField(
                  hintText: 'Enter your password',
                  labelText: 'Password',
                  onChanged: (data) {
                    password = data;
                  },
                ),
      
                SizedBox(height: 20),
      
                CustomButom(
                  butomname:  "REGISTER",
                  onTap: () async {
                          if (formkey.currentState!.validate()) {
                             isLoading = true;
                            setState(() {
                             
                            });
                            try {
                              var auth = FirebaseAuth.instance;
                              UserCredential user =
                                  await auth.createUserWithEmailAndPassword(
                                email: email!,
                                password: password!,
                              );
      
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("✅ تم التسجيل بنجاح!"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pop(context);
                            } on FirebaseAuthException catch (e) {
                              String message = "حدث خطأ أثناء التسجيل";
      
                              if (e.code == 'email-already-in-use') {
                                message = "⚠️ البريد الإلكتروني مستخدم بالفعل!";
                              } else if (e.code == 'weak-password') {
                                message = "🔒 كلمة المرور ضعيفة جدًا!";
                              } else if (e.code == 'invalid-email') {
                                message = "📧 البريد الإلكتروني غير صالح!";
                              }
      
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(message),
                                    backgroundColor: Colors.red),
                              );
                            } catch (e) {
                              print(e);
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                  "❌ يرجى إدخال البريد الإلكتروني وكلمة المرور"),
                              backgroundColor: Colors.red,
                            ));
                          }  isLoading =false;
                          setState(() {
                           
                          });
       
                          
                          
                        },
                ),
      
                SizedBox(height: 10),
      
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "LOGIN",
                        style: TextStyle(
                            color: Color(0xFFC7EDE6),
                            fontWeight: FontWeight.bold),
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
