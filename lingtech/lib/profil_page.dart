// import 'package:flutter/material.dart';
// import 'package:lingtech/auth/auth_service.dart';

// class ProfilPage extends StatefulWidget {
//   State<ProfilPage> createState() => _ProfilPage();
// }

// class _ProfilPage extends State<ProfilPage> {
//   final authService = AuthService();
//   void logout() async {
//     await authService.signOut();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentEmail = authService.getCurrentUserEmail();
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Profile"),
//         actions: [
//           IconButton(
//             onPressed: logout,
//             icon: const Icon(Icons.logout),
//           )
//         ],
//       ),
//       body: Center(
//         child: Text(currentEmail.toString()),
//       ),
//     );
//   }
// }
