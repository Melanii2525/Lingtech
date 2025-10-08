import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/auth/auth_service.dart';
import 'package:twitter_login/twitter_login.dart';

class Masuk extends StatefulWidget {
  const Masuk({super.key});

  @override
  MasukState createState() => MasukState();
}

class MasukState extends State<Masuk> {
  final authService = AuthService();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool isPasswordVisible = false;

  void masuk() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    try {
      await authService.signInWithEmailPassword(email, password);
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/ayobelajar');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Login gagal: $e")),
        );
      }
    }
  }

  void loginWithTwitter() async {
    final twitterLogin = TwitterLogin(
      apiKey: 'tfMRBjfUKD5j6QlvXvzcxNgfJ',
      apiSecretKey: '0aQPhAI9pC7RKwUTqFydRzHChwvfGPuQ9vqDFutrAPnvnsOgWK',
      redirectURI: 'https://lingtech-5c937.firebaseapp.com/__/auth/handler',
    );

    final authResult = await twitterLogin.login();

    switch (authResult.status) {
      case TwitterLoginStatus.loggedIn:
        final user = authResult.user;
        // Simpan user info kalau diperlukan
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/ayobelajar');
        }
        break;
      case TwitterLoginStatus.cancelledByUser:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login dibatalkan oleh pengguna')),
        );
        break;
      case TwitterLoginStatus.error:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Terjadi kesalahan: ${authResult.errorMessage}')),
        );
        break;
      default:
        break;
    }
  }

  Widget _buildTextField(
    String hint,
    TextEditingController controller, {
    bool isPassword = false,
    bool isVisible = false,
    VoidCallback? onToggle,
  }) {
    return IntrinsicHeight(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFBDBDBD), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: const Color(0x99FFFFFF),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        width: double.infinity,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                obscureText: isPassword && !isVisible,
                style: GoogleFonts.lexendDeca(
                  color: const Color(0xFF000000),
                  fontSize: 18,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
            ),
            if (isPassword)
              GestureDetector(
                onTap: onToggle,
                child: Icon(
                  isVisible ? Icons.visibility : Icons.visibility_off,
                  color: const Color(0xFF757575),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, top: 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        size: 36,
                        color: Color(0xB3FFC107),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 34, horizontal: 38),
                  height: screenHeight * 0.2,
                  width: screenWidth * 0.5,
                  child: Image.asset(
                    "assets/logo1.png",
                    fit: BoxFit.contain,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 14, left: 12),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Masuk ke Akun Anda",
                    style: GoogleFonts.lexendDeca(
                      color: const Color(0xFF000000),
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _buildTextField("Email", _emailController),
                _buildTextField(
                  "Kata Sandi",
                  _passwordController,
                  isPassword: true,
                  isVisible: isPasswordVisible,
                  onToggle: () {
                    setState(() => isPasswordVisible = !isPasswordVisible);
                  },
                ),
                InkWell(
                  onTap: masuk,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xE33F51B5),
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xE33F51B5),
                          Color(0xBAFFC107),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: Text(
                      "Masuk",
                      style: GoogleFonts.lexendDeca(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Text(
                  "Atau masuk dengan",
                  style: GoogleFonts.lexendDeca(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // TODO: Tambah login Google
                      },
                      child: Image.asset("assets/google.png", width: 48, height: 48),
                    ),
                    const SizedBox(width: 30),
                    GestureDetector(
                      onTap: () {
                        // TODO: Tambah login Facebook
                      },
                      child: Image.asset("assets/facebook.png", width: 48, height: 48),
                    ),
                    const SizedBox(width: 30),
                    GestureDetector(
                      onTap: loginWithTwitter,
                      child: Image.asset("assets/twit.png", width: 48, height: 48),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Belum memiliki akun? ",
                      style: GoogleFonts.lexendDeca(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/daftar');
                      },
                      child: Text(
                        "Daftar",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF3F51B5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}