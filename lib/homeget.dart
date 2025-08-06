import 'package:demoaug/appcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Homeget extends StatelessWidget {
   Homeget({super.key});
  AppController appController = Get.put(AppController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getBody(),

    );
  }

  _getBody(){
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
              onTap: (){
                appController.increase();
      
              },
              child: Icon(Icons.add,size: 50,)),
      
          SizedBox(height: 10,),
        Obx(()=>Text(
          appController.n.toString(),
          style: TextStyle(
           color: Colors.blue,
           fontSize: 24
          ),


        )),

          SizedBox(height: 10,),

          InkWell(
              onTap: (){
                appController.decrease();


              },
              child: Icon(Icons.minimize,size: 50))
        ],
      ),
    );
  }
}
