import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message_model.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/chat_buble.dart';
class ChatView extends StatelessWidget {
   ChatView({super.key});
   final _controller = ScrollController();
   CollectionReference messages = FirebaseFirestore.instance.collection('messages');
   TextEditingController controller = TextEditingController();
   @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
        stream: messages.orderBy('createdAt' , descending: true).snapshots(),
        builder: (context , snapshot){
          if(snapshot.hasData){
            List<MessageModel> messagesList = [];
            for(int i = 0 ;i < snapshot.data!.docs.length; i++){
              messagesList.add(MessageModel.fromJson(snapshot.data!.docs[i]));
            }
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                backgroundColor: kPrimaryColor,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(kLogo ,
                      height: 50,
                    ),
                    Text('Chat' , style: TextStyle(
                        color: Colors.white
                    ),
                    ),
                  ],
                ),
              ),
              body: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      reverse: true,
                      controller: _controller,
                      itemCount: messagesList.length,
                      itemBuilder: (context , index){
                      return ChatBuble(message: messagesList[index],);
                    },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: TextField(
                      controller: controller,
                      onSubmitted: (data){
                        messages.add({
                          'message' : data,
                          'createdAt' : DateTime.now(),
                        },
                        );
                        controller.clear();
                        _controller.animateTo(0,
                            duration: Duration(seconds: 1),
                            curve: Curves.fastOutSlowIn,
                        );
                      },
                      decoration: InputDecoration(
                          hintText: 'Send Message',
                          hintStyle: TextStyle(
                              color: kPrimaryColor
                          ),
                          suffixIcon: Icon(
                              Icons.send
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: kPrimaryColor,
                              )
                          )
                      ),
                    ),
                  )
                ],
              ) ,
            );
          }else {
            return Text('Loading..');
          }
        },
    );
  }
}
// Scaffold(
// appBar: AppBar(
// automaticallyImplyLeading: false,
// centerTitle: true,
// backgroundColor: kPrimaryColor,
// title: Row(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
// Image.asset(kLogo ,
// height: 50,
// ),
// Text('Chat' , style: TextStyle(
// color: Colors.white
// ),
// ),
// ],
// ),
// ),
// body: Column(
// children: [
// Expanded(
// child: ListView.builder(itemBuilder: (context , index){
// return ChatBuble();
// },
// ),
// ),
// Padding(
// padding: const EdgeInsets.all(20),
// child: TextField(
// controller: controller,
// onSubmitted: (data){
// messages.add({
// 'message' : data,
// },
// );
// },
// decoration: InputDecoration(
// hintText: 'Send Message',
// hintStyle: TextStyle(
// color: kPrimaryColor
// ),
// suffixIcon: Icon(
// Icons.send
// ),
// border: OutlineInputBorder(
// borderRadius: BorderRadius.circular(16),
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(16),
// borderSide: BorderSide(
// color: kPrimaryColor,
// )
// )
// ),
// ),
// )
// ],
// ) ,
// );
