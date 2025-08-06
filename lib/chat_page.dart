import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demoaug/auth_service.dart';
import 'package:demoaug/chat_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final String receiverEmail;
  final String receiverId;

   ChatPage({
    super.key,
    required this.receiverEmail,
    required this.receiverId,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController messageController = TextEditingController();
  FocusNode myFocusNode = FocusNode();
  ScrollController scrollController = ScrollController();

  final ChatService chatService = ChatService();

  final AuthService authService = AuthService();

  void initState(){
    super.initState();
    myFocusNode.addListener(() {
      if (myFocusNode.hasFocus) {
        Future.delayed(Duration(microseconds: 500),() => scrollDown());

      }
    });

  }

  scrollDown(){
    scrollController.animateTo(scrollController.position.maxScrollExtent, duration: Duration(seconds: 1), curve: Curves.fastOutSlowIn);




  }

  void dispose(){
    myFocusNode.dispose();
    messageController.dispose();
    super.dispose();
  }
  sendMessage() async{
    if(messageController.text.isEmpty){
      await chatService.sendMessage(widget.receiverId, messageController.text);
      messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat with")),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          TextField(
            controller: messageController,
            obscureText: true,
            decoration: const InputDecoration(labelText: "Password"),
          ),
        ],
      )
    );
  }

  _buildMessageList() {
    String sendrId = authService.getCurrentUser()!.uid;
    return StreamBuilder(stream: chatService.getMessage(widget.receiverId, sendrId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text("error");
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Text("Loading...");
          }
          return ListView(
            children:
              snapshot.data!.docs.map((doc) => _buildMessageItem(doc)).toList(),
          );
        },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc){
    Map<String,dynamic> data = doc.data() as Map<String,dynamic>;
    bool isCurrentUser = data['senderId'] == authService.getCurrentUser()!.uid;
    var alignment = isCurrentUser ?Alignment.centerRight : Alignment.centerLeft;
    return

      Container
        (
        alignment: alignment,
          child: Column(
            crossAxisAlignment: isCurrentUser? CrossAxisAlignment.end:CrossAxisAlignment.start,
            children: [
              ChatBubble(message: data["message"], isCurrentUser: isCurrentUser)
            ],
          ));
  }
}


class ChatBubble extends StatelessWidget {
  final String message;
  final bool isCurrentUser;
  const ChatBubble({super.key,required this.message,required this.isCurrentUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isCurrentUser ? Colors.green : Colors.grey.shade500
      ),
      child:
      Text(message)

    );
  }
}
