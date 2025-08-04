import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/Pages/register_page.dart';
import 'package:scholar_chat/components/custom_Text_field.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../components/Custom_Button.dart';
import '../constants/colors.dart';
import '../helper/showSnackBar.dart';
import 'chat_page.dart';

class login extends StatefulWidget {
  static String id = 'login';

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  String? email, password;

  @override
  bool loading = false;
  Widget build(BuildContext context) {
    GlobalKey<FormState> key = GlobalKey();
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
                        'LOGIN',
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
                      }),
                ),
                const SizedBox(
                  height: 15,
                ),
                CustomButton(
                    text: 'LOGIN',
                    onTap: () async {
                      if(key.currentState!.validate()){
                        loading = true;
                      setState(() {});
                      try {
                        await loginUser();
                        Navigator.pushNamed(context, chatPage.id,arguments: email);
                      } on FirebaseAuthException catch (e) {
                        print(e);
                        if (e.code == 'invalid-credential') {
                          showSnackBar(context, 'wrong email or password');
                        }
                      }
                      loading = false;
                      setState(() {});
                      }
                    }),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Do not have an account ?  ',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    GestureDetector(
                      child: Text(
                        'Register',
                        style: TextStyle(
                          color: Color(0xffC7EDE6),
                        ),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, register.id,arguments: email);
                      },
                    ),
                  ],
                ),
              ],
            ),
          )),
    );
  }

  Future<void> loginUser() async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
