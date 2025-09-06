import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/firebase_options.dart';
import 'package:scholar_chat/views/chat_view.dart';
import 'package:scholar_chat/views/login_view.dart';
import 'package:scholar_chat/views/registration_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const Scholarchat());

  
}
class Scholarchat extends StatelessWidget{
  const Scholarchat({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        RegistrationView.id :(context)=>  RegistrationView(),
         LoginView.id : (context)=>  LoginView(),
         ChatView.id :(context)=> ChatView(),
        
      },
       debugShowCheckedModeBanner: false,
      initialRoute:LoginView.id ,
    );
  }

}
