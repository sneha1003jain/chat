import 'package:demoaug/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  TextEditingController _emailController =TextEditingController();
  TextEditingController _passwordController =TextEditingController();
  TextEditingController _confirmpasswordController =TextEditingController();

  register(BuildContext context){
    final authService = AuthService();
    if(_passwordController.text == _confirmpasswordController.text){
      try{
        authService.signinwithemailpassword(
            _emailController.text, _passwordController.text);
      }
      catch(e){
        showDialog(context: context, builder: (context)=>AlertDialog(
            title: Text(e.toString()),
        ));
      }
    }


  }

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        TextField(
          controller: _emailController,
          decoration: const InputDecoration(labelText: "Email"),
        ),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: const InputDecoration(labelText: "Password"),
        ),

        TextField(
          controller: _confirmpasswordController,
          obscureText: true,
          decoration: const InputDecoration(labelText: " Confirm Password"),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: register(context),
          child:
          const Text("Login"),
        ),
      ],

    );
  }
}
