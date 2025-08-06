import 'package:demoaug/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final void Function() onTap;
   LoginPage({super.key,required this.onTap});

  TextEditingController _emailController =TextEditingController();
  TextEditingController _passwordController =TextEditingController();

  login(){
    final authService = AuthService();
    authService.signinwithemailpassword(_emailController.text, _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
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
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed:  login,
            child:
            const Text("Login"),
          ),
        ],

      ),
    );
  }
}
