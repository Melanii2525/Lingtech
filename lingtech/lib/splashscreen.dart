import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  SplashscreenState createState() => SplashscreenState();
}

class SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), checkLoginStatus); 
  }

  void checkLoginStatus() {
    final session = Supabase.instance.client.auth.currentSession;

    if (session != null) {
      // Pengguna sudah login, langsung ke halaman beranda
      Navigator.pushReplacementNamed(context, '/ayobelajar');
    } else {
      // Belum login, arahkan ke halaman pilihan_dm
      Navigator.pushReplacementNamed(context, '/welcome');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFFFFFFFF),
          child: Center(
            child: Image.asset(
              "assets/logo1.png",
              width: 200,
              height: 200,
            ),
          ),
        ),
      ),
    );
  }
}
