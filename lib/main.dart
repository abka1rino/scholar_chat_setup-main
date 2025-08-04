import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/Pages/login_page.dart';
import 'package:scholar_chat/Pages/register_page.dart';

import 'Pages/chat_page.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        login.id:(context)=>login(),
        register.id:(context)=>register(),
        chatPage.id:(context)=>chatPage(),
      },
      home: Scaffold(
        body: login(),
      ),
    );
  }
}
