import 'package:flutter/material.dart';

import '../constants/colors.dart';

class chatBubble extends StatelessWidget {
  String message;
  chatBubble({required this.message});
  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.centerRight,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Text(message),
          decoration: BoxDecoration(
            color: kprimarycolor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
              bottomLeft: Radius.circular(30),
            ),
          ),
        ));
  }
}

class chatBubbleFriend extends StatelessWidget {
  String message, name;
  chatBubbleFriend({required this.message, required this.name});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 25.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text(
              name,
              style: TextStyle(
                color: Colors.tealAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Text(message),
              decoration: BoxDecoration(
                color: Color(0xff0257a5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
            )),
      ],
    );
  }
}
