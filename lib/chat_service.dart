import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class ChatService{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Stream<List<Map<String,dynamic>>> getUserStream(){
    return _firestore.collection("Users").snapshots().map((snapshot){
      return snapshot.docs.map((doc){
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  Future<void> sendMessage(String receiverid,message)async {
    final String currentUserId = auth.currentUser!.uid;
    final String currentUserEmail = auth.currentUser!.email!;
    final Timestamp timestamp = Timestamp.now();

    Message newMessage = Message(senderId:currentUserId, receiverId:receiverid, message:message, senderEmail:currentUserEmail, timestamp:timestamp);
    List<String> ids = [currentUserId,receiverid];
    ids.sort;
    String chatRoomId = ids.join('_');
    
    _firestore.collection("chat_rooms").doc(chatRoomId).collection("messages").add(newMessage.toMap());

  }

  //getMessages
 Stream<QuerySnapshot> getMessage(String userId,otherUserId){
   List<String> ids = [userId,otherUserId];
   ids.sort;
   String chatRoomId = ids.join('_');


   return
     _firestore.collection("chat_rooms").doc(chatRoomId).collection("messages").orderBy("timestamp",descending: false).snapshots();



 }
}

class Message {
  final String senderId;
  final String receiverId;
  final String message;
  final String senderEmail;
  final Timestamp timestamp;

  const Message({required this.senderId, required this.receiverId, required this.message, required this.senderEmail,
      required this.timestamp});

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'senderEmail': senderEmail,
      'timestamp': timestamp,
    };
  }
}
