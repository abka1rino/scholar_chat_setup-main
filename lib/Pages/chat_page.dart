import 'package:flutter/material.dart';
import 'package:scholar_chat/models/Messages.dart';
import 'package:scholar_chat/models/name.dart';
import '../components/chatBubble.dart';
import '../constants/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class chatPage extends StatelessWidget {
  static String id = 'chatPage';
  var userName;
  String? messagetext;
  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    final ScrollController _scrollController = ScrollController();
    TextEditingController controller = TextEditingController();
    CollectionReference messages =
        FirebaseFirestore.instance.collection('messages');
    final Stream<QuerySnapshot> messagesStream =
        messages.orderBy('time', descending: true).snapshots();
    return StreamBuilder(
        stream: messagesStream,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          List<Name> nameList = [];
          List<Messages> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            try {
              messagesList.add(Messages.fromJson(snapshot.data!.docs[i]));
            } catch (e) {}
            try {
              nameList.add(Name.fromJson(snapshot.data!.docs[i]));
            } catch (e) {
              print(e);
            }
          }
          Map<String, String> nameMap = {};
          for (int i = 0; i < nameList.length; i++) {
            nameMap[nameList[i].email] = nameList[i].name;
          }
          return Scaffold(
            backgroundColor: Colors.blueGrey,
            appBar: AppBar(
              backgroundColor: kprimarycolor,
              title:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Image.asset(
                  'assets/images/scholar.png',
                  height: 60,
                ),
                Text(
                  'Chat',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ]),
              automaticallyImplyLeading: false,
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      reverse: true,
                      controller: _scrollController,
                      itemCount: messagesList.length,
                      itemBuilder: (context, index) {
                        String temp = messagesList[index].sender;
                        temp = temp.substring(0, temp.indexOf('.'));
                        print(nameMap[temp]);
                        return messagesList[index].sender == email
                            ? chatBubble(
                                message: messagesList[index].Message,
                              )
                            : chatBubbleFriend(
                                message: messagesList[index].Message,
                                name: nameMap[temp] ?? 'unknown',
                              );
                      }),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 5, bottom: 20, right: 16, left: 16),
                  child: TextField(
                      controller: controller,
                      onChanged: (data) {
                        messagetext = data;
                      },
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: 'Type a message',
                          suffixIcon: GestureDetector(
                              child: Icon(Icons.send),
                              onTap: () {
                                messages.add({
                                  'sender': email,
                                  'message': messagetext,
                                  'time': DateTime.now(),
                                });
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  _scrollController.jumpTo(0);
                                });
                                controller.clear();
                              }),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(15),
                          ))),
                ),
              ],
            ),
          );
        });
  }
}
