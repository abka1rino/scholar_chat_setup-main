import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/Pages/chat_page.dart';
import 'package:scholar_chat/components/custom_Text_field.dart';
import 'package:scholar_chat/models/Messages.dart';

import '../components/Custom_Button.dart';
import '../constants/colors.dart';
import '../helper/showSnackBar.dart';
import 'login_page.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class register extends StatefulWidget {
  static String id = 'register';

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  String? email, password, name;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> key = GlobalKey();
    CollectionReference messages =
        FirebaseFirestore.instance.collection('messages');
    return ModalProgressHUD(
      inAsyncCall: loading,
      child: Scaffold(
          backgroundColor: kprimarycolor,
          body: Form(
            key: key,
            child: ListView(
              children: [
                const SizedBox(
                  height: 70,
                ),
                Image.asset(
                  "assets/images/scholar.png",
                  height: 100,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Scholar Caht',
                      style: TextStyle(
                          fontSize: 30,
                          fontFamily: 'pacifico',
                          color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 90,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'REGISTER',
                        style: TextStyle(fontSize: 30, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: CustomTextField(
                    hintText: 'name',
                    onChanged: (value) {
                      name = value;
                    },
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: CustomTextField(
                    hintText: 'Email',
                    onChanged: (value) {
                      email = value;
                    },
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: CustomTextField(
                    obscureText: true,
                    hintText: 'Password',
                    onChanged: (value) {
                      password = value;
                    },
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                CustomButton(
                  text: 'REGISTER',
                  onTap: () async {
                    if (key.currentState!.validate()) {
                      loading = true;
                      setState(() {});
                      try {
                        await newUser();
                        String temp = email as String;
                        temp = temp.substring(0, temp.indexOf('.'));
                        print(temp);
                        await messages.add({
                          'name': name,
                          'email': temp,
                          'time': DateTime.now(),
                        });
                        Navigator.pushNamed(context, chatPage.id,
                            arguments: email);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'email-already-in-use') {
                          showSnackBar(context,
                              'The account already exists for that email.');
                        } else if (e.code == 'weak-password') {
                          showSnackBar(
                              context, 'The password provided is too weak.');
                        }
                      } catch (e) {
                        print(e);
                      }
                      loading = false;
                      setState(() {});
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'I already have an account !  ',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    GestureDetector(
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: Color(0xffC7EDE6),
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ],
            ),
          )),
    );
  }

  Future<void> newUser() async {
    final credential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
