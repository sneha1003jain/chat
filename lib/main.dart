import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demoaug/auth_gate.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AuthGate(), // ✅ Your login screen here
    );
  }
}

class LoginorRegisterPage extends StatefulWidget {
  const LoginorRegisterPage({super.key});

  @override
  State<LoginorRegisterPage> createState() => _LoginorRegisterPageState();
}

class _LoginorRegisterPageState extends State<LoginorRegisterPage> {
  bool showLoginPage = true;

  void togglePage(){
    setState(() {
      showLoginPage = !showLoginPage;
    });

  }
  @override
  Widget build(BuildContext context) {
    if(showLoginPage){
      return  LoginPage(
        onTap:togglePage
      );
    }
    else{
      return RegisterPage(
          onTap:togglePage

      );
    }
  }
}

class RegisterPage extends StatelessWidget {
  final void Function() onTap;
  const RegisterPage({super.key,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}



// class LoginorRegisterPage extends StatefulWidget {
//   const LoginorRegisterPage({super.key});
//
//   @override
//   State<LoginorRegisterPage> createState() => _LoginorRegisterPageState();
// }
//
// class _LoginorRegisterPageState extends State<LoginorRegisterPage> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   // bool isLoading = false;
//   String? errorMessage;
//
//   Future<void> login() async {
//     setState(() {
//       // isLoading = true;
//       errorMessage = null;
//     });
//
//     try {
//       final credential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(
//         email: _emailController.text,
//         password: _passwordController.text,
//       );
//           debugPrint("✅ Login Success: ${credential}");
//           // Navigate to home or chat page
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (_) => const ChatHomePage()),
//           );
//
//
//
//
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'weak-password') {
//         print('The password provided is too weak.');
//       } else if (e.code == 'email-already-in-use') {
//
//         print('The account already exists for that email.');
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const ChatHomePage()),
//         );
//       }
//     } catch (e) {
//       print(e);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             if (errorMessage != null)
//               Text(errorMessage!, style: const TextStyle(color: Colors.red)),
//             TextField(
//               controller: _emailController,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             TextField(
//               controller: _passwordController,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: "Password"),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed:  login,
//               child:
//               const Text("Login"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// class ChatHomePage extends StatelessWidget {
//   const ChatHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final currentUser = FirebaseAuth.instance.currentUser;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Welcome, ${currentUser?.email ?? ''}"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () async {
//               await FirebaseAuth.instance.signOut();
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginPage()),
//               );
//             },
//           )
//         ],
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('users')
//             .where('uid', isNotEqualTo: currentUser?.uid) // Exclude self
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           final users = snapshot.data?.docs ?? [];
//
//           if (users.isEmpty) {
//             return const Center(child: Text("No other users found."));
//           }
//
//           return ListView.builder(
//             itemCount: users.length,
//             itemBuilder: (context, index) {
//               final userData = users[index].data() as Map<String, dynamic>;
//               return ListTile(
//                 title: Text(userData['name'] ?? ''),
//                 subtitle: Text(userData['email'] ?? ''),
//                 onTap: () {
//                   final selectedUserId = userData['uid'];
//                   final selectedUserName = userData['name'];
//                   // 👇 Navigate to chat screen
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ChatPage(
//                         myId: currentUser!.uid,
//                         otherUserId: selectedUserId,
//                         otherUserName: selectedUserName,
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }



