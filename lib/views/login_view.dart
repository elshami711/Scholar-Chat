// ignore_for_file: prefer_const_constructors, unused_local_variable, must_be_immutable, prefer_const_constructors_in_immutables

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/views/chat_view.dart';
import 'package:scholar_chat/views/registration_view.dart';
import 'package:scholar_chat/widgets/Custom_butom.dart';
import 'package:scholar_chat/widgets/Custom_text_field.dart';

class LoginView extends StatefulWidget{
    LoginView({Key? key}) : super(key: key);
  static String id = "LoginView";

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String ?email;

  String ?password;

   bool isLoading = false;

  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPraimiryColor,
        
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 7),
          child: Form(
            key: formkey,
            
            child: ListView(
                children: [
                  SizedBox(
                      height: 130,
                  ),
                  Image.asset('assets/images/scholar.png',
                  height: 100,
                  ),
                  Text("scholar chat",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    
                          
                  ),
                  ),
                  SizedBox(
                    height: 100,
                  ),
                 
                    
                     Align( 
                    
                      alignment: Alignment.centerLeft,
                      heightFactor: 2,
                      
                      child: Text('LOGIN',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.white,
                      
                        fontSize: 20
                      ),
                      ),
                    ),
                  
                 CustomTextField(
                  hintText: 'enter your email',
                  labelText: ' email',
                  onChanged: (data) {
                    email=data;
                    
                  },
            
                 ),
                 CustomTextField(
                  onChanged: (p0) {
                    password=p0;
                  },
                  hintText: 'enter your password',
                  labelText: 'password',
                 ),
                 CustomButom(
                  butomname: "LOGIN",
                  onTap:  () async {
                   if (formkey.currentState!.validate()) {
                    isLoading= true;
                    setState(() {
                      
                    });
        try {
                var auth= FirebaseAuth.instance;
                 UserCredential user = await auth.signInWithEmailAndPassword(
                 email: email!,
                  password: password!
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
              content: Text("welcome ${user.user!.email}  🔥 "),
              backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.pushNamed(context, ChatView.id,arguments: email);
              } on FirebaseAuthException catch (e) {
                String errorMessage;
                    switch (e.code) {
              case 'invalid-email':
                errorMessage = "❌ Invalid email format.";
                break;
              case 'user-not-found':
                errorMessage = "❌ No user found with this email.";
                break;
              case 'wrong-password':
                errorMessage = "❌ Incorrect password. Please try again.";
                break;
              case 'user-disabled':
                errorMessage = "❌ This account has been disabled.";
                break;
              case 'too-many-requests':
                errorMessage = "❌ Too many failed login attempts. Try again later.";
                break;
              case 'network-request-failed':
                errorMessage = "❌ No internet connection. Please check your network.";
                break;
              default:
                errorMessage = "❌ An unexpected error occurred: ${e.message}";
                
                    }
        ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(errorMessage),
              backgroundColor: Colors.red,
              ),
                    );
              } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ Unexpected error: ${e.toString()}"),
              backgroundColor: Colors.red,
              ),
                    );
                  }isLoading = false;
                      setState(() {
                        
                      });
      }               else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("⚠️ Fucking enter both email and password! 😡") ,
                        backgroundColor: Colors.red,
                        )
                      );
                      
      }
                     
            
            
                  },
                 ),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                    children:  [
                      Text("don't have an account ",
                      style: TextStyle(
                      color: Colors.white,
                      ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RegistrationView.id);
                        },
                        child: Text("REGISTER",
                        style: TextStyle(
                        color: Color(0xFFC7EDE6),
                        ),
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