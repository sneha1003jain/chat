import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(child: Icon(
            Icons.message
          )),

          Padding(padding: EdgeInsets.only(left: 25),
          child: ListTile(

            title: Text("Home"),
            leading: Icon(Icons.home),
             onTap: (){

             },

          ),) ,

          Padding(padding: EdgeInsets.only(left: 25),
          child: ListTile(

            title: Text("Settings"),
            leading: Icon(Icons.settings),
             onTap: (){

             },
          ),),
          Padding(padding: EdgeInsets.only(left: 25),
          child: ListTile(

            title: Text("Logout"),
            leading: Icon(Icons.settings),
             onTap: (){

             },
          ),)

        ],
      ),
    );
  }
}
