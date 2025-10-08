/*

AUTH GATE - This will continuously listen for auth state changes.

--------------------------------------------------------------------------------

unauthenticated -> Login Page
authenticated -> Profile Page

*/

import 'package:flutter/material.dart';
import 'package:lingtech/daftar.dart';
import 'package:lingtech/masuk.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final session = snapshot.hasData ? snapshot.data!.session : null;

        if (session != null) {
          return const Masuk();
        } else {
          return const Daftar();
        }
      },
    );
  }
}