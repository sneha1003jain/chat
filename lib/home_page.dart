import 'package:demoaug/chat_service.dart';
import 'package:demoaug/main.dart';
import 'package:demoaug/my_drawer.dart';
import 'package:flutter/material.dart';

import 'auth_service.dart';
import 'chat_page.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});

  final  ChatService chatService = ChatService();
  final  AuthService authService = AuthService();

  void logOut(){
    final auth = AuthService();
    auth.signOut();

  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("HomePage"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,

        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.logout))
        ],
      ),
      drawer: MyDrawer(),
      body: buildUserList(),
    );
  }

  buildUserList(){
    return StreamBuilder(stream:chatService.getUserStream(), builder:(context,snapshot){
      if(snapshot.hasError){
        return Text("Error");
      }

      if(snapshot.connectionState == ConnectionState.waiting){
        return Text("Loading...");

      }
      return ListView(
        children: snapshot.data!.map<Widget>((userData)=>_buildUserListItem(userData,context)).toList());

    }
    );

  }

   Widget _buildUserListItem(Map<String,dynamic> userData,BuildContext context){
     if(userData['email'] != authService.getCurrentUser()) {
       return
         UserTile(text: userData["email"], onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (context) =>
               ChatPage(
                 receiverEmail : userData["email"],
                   receiverId: "")));
         });
     }
     else{
       return Container();
     }

   }
}


class UserTile extends StatelessWidget {
  final String text;
  void Function() onTap;
   UserTile({super.key,required this.text,required this.onTap}) {
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child:Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary
        ),
        child: Row(
          children: [
            Icon(Icons.person),
            Text(text)
          ],
        ),


      ) ,

    );
  }
}

