// import 'package:lingtech/auth/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:lingtech/daftar.dart';

// class Loginpage extends StatefulWidget {
//   const Loginpage({super.key});

//   @override
//   State<Loginpage> createState() => _Loginpage();
// }

// class _Loginpage extends State<Loginpage> {
//   final authService = AuthService();

//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   void login() async {
//     final email = _emailController.text;
//     final password = _passwordController.text;

//     try {
//       await authService.signInWithEmailPassword(email, password);
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text("Error: $e")));
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login"),),
//       body: ListView(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 50),
//         children: [
//           TextField(
//             controller: _emailController,
//             decoration: const InputDecoration(labelText: "Email"),
//           ),

//           TextField(
//             controller: _passwordController,
//             decoration: const InputDecoration(labelText: "Password"),
//           ),

//           const SizedBox(height: 12),

//           ElevatedButton(
//             onPressed: login, 
//             child: const Text("Login"),
//           ),

//           const SizedBox(height: 12),

//           GestureDetector(
//             onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Daftar())),
//             child: Center(child: Text("Tidak punya akun? Daftar")),
//           )
        
//         ],
//       ),
//     );
//   }
// }
