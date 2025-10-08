import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/auth/auth_service.dart'; // Tambahkan ini

class Daftar extends StatefulWidget {
  const Daftar({super.key});

  @override
  State<Daftar> createState() => DaftarState();
}

class DaftarState extends State<Daftar> {
  final authService = AuthService();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  Widget _buildTextField(
    String hint, {
    bool isPassword = false,
    bool isVisible = false,
    VoidCallback? onToggle,
    required TextEditingController controller,
  }) {
    return IntrinsicHeight(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFBDBDBD), width: 1),
          borderRadius: BorderRadius.circular(10),
          color: const Color(0x99FFFFFF),
        ),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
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
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: InputBorder.none,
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

  void signUp() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field wajib diisi")),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password tidak sama")),
      );
      return;
    }

    try {
      await authService.signUpWithEmailPassword(email, password);
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/ayobelajar');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal daftar: $e")),
        );
      }
    }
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  color: const Color(0xFFFAFAFA),
                  width: double.infinity,
                  height: double.infinity,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                        Center(
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 34),
                            height: screenHeight * 0.2,
                            width: screenWidth * 0.5,
                            child: Image.asset(
                              "assets/logo1.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 14, left: 20),
                          child: Text(
                            "Buat Akun Anda",
                            style: GoogleFonts.lexendDeca(
                              color: const Color(0xFF000000),
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        _buildTextField(
                          "Email",
                          controller: _emailController,
                        ),
                        _buildTextField(
                          "Kata Sandi",
                          isPassword: true,
                          isVisible: isPasswordVisible,
                          onToggle: () => setState(
                              () => isPasswordVisible = !isPasswordVisible),
                          controller: _passwordController,
                        ),
                        _buildTextField(
                          "Konfirmasi Kata Sandi",
                          isPassword: true,
                          isVisible: isConfirmPasswordVisible,
                          onToggle: () => setState(() =>
                              isConfirmPasswordVisible =
                                  !isConfirmPasswordVisible),
                          controller: _confirmPasswordController,
                        ),
                        InkWell(
                          onTap: signUp, // GANTI DI SINI
                          child: IntrinsicHeight(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xE33F51B5),
                                    blurRadius: 4,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                gradient: const LinearGradient(
                                  begin: Alignment(-1, -1),
                                  end: Alignment(-1, 1),
                                  colors: [
                                    Color(0xE33F51B5),
                                    Color(0xBAFFC107),
                                  ],
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 17),
                              margin: const EdgeInsets.only(
                                  bottom: 40, left: 30, right: 30),
                              width: double.infinity,
                              child: Center(
                                child: Text(
                                  "Daftar",
                                  style: GoogleFonts.lexendDeca(
                                    color: const Color(0xFF000000),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            "Atau masuk dengan",
                            style: GoogleFonts.lexendDeca(
                              color: const Color(0xFF000000),
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/google.png",
                                width: 48, height: 48),
                            const SizedBox(width: 20),
                            Image.asset("assets/facebook.png",
                                width: 48, height: 48),
                            const SizedBox(width: 20),
                            Image.asset("assets/twit.png",
                                width: 48, height: 48),
                          ],
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}