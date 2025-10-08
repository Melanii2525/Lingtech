// import 'package:flutter/material.dart';
// import 'package:lingtech/auth/auth_service.dart';

// class DaftarPage extends StatefulWidget {
//   State<DaftarPage> createState() => _DaftarPage();
// }

// class _DaftarPage extends State<DaftarPage> {
//   final authService = AuthService();

//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPassword = TextEditingController();

//   void signUp() async {
//     final email = _emailController.text;
//     final password = _passwordController.text;
//     final confirmPassword = _confirmPassword.text;

//     if (password != confirmPassword) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("Password tidak sama")));
//       return;
//     }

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
//       appBar: AppBar(title: Text("Sign Up"),
//       ),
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
//             obscureText: true,
//           ),

//           TextField(
//             controller: _confirmPassword,
//             decoration: const InputDecoration(labelText: "Confirm Password"),
//             obscureText: true,
//           ),

//           const SizedBox(height: 12),

//           ElevatedButton(
//             onPressed: signUp, 
//             child: const Text("Sign Up"),
//           ),     
//         ],
//       ),
//     );
//   }
// }
