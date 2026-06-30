import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../widgets/bottom_nav_screen.dart';
import 'register_screen.dart';
import 'verify_email_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final email =
      TextEditingController();

  final password =
      TextEditingController();

  bool loading = false;
  bool obscurePassword = true;

  static const primaryColor =
      Color(0xffFF6B35);

  Future<void> login() async {
    if (email.text.trim().isEmpty ||
        password.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Semua field wajib diisi'),
        ),
      );
      return;
    }

    try {
      setState(() {
        loading = true;
      });

      UserCredential user =
          await FirebaseAuth.instance
              .signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      await user.user?.reload();

      User? currentUser =
          FirebaseAuth.instance.currentUser;

      if (currentUser != null &&
          !currentUser.emailVerified) {
        await FirebaseAuth.instance
            .signOut();

        if (!mounted) return;

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              'Silakan verifikasi email terlebih dahulu.',
            ),
          ),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const VerifyEmailScreen(),
          ),
        );

        return;
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const BottomNavScreen(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message =
          'Terjadi kesalahan';

      switch (e.code) {
        case 'user-not-found':
          message =
              'Email tidak ditemukan';
          break;

        case 'wrong-password':
        case 'invalid-credential':
          message =
              'Password salah';
          break;

        case 'invalid-email':
          message =
              'Format email tidak valid';
          break;

        case 'too-many-requests':
          message =
              'Terlalu banyak percobaan login.';
          break;

        case 'user-disabled':
          message =
              'Akun telah dinonaktifkan.';
          break;
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(content: Text(message)),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> resetPassword() async {
    if (email.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Masukkan email terlebih dahulu.',
          ),
        ),
      );
      return;
    }

    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(
        email: email.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Link reset password telah dikirim ke email.',
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(e.message ?? 'Error'),
        ),
      );
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),
      body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(25),
    child: Column(
      children: [
        const SizedBox(height: 40),

        Image.asset(
          'assets/images/logo.png',
          height: 120,
        ),

        const SizedBox(height: 20),

        const Text(
          "Welcome Back",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          "Split Smart, Travel Together",
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 40),

        TextField(
          controller: email,
          keyboardType:
              TextInputType.emailAddress,
          textInputAction:
              TextInputAction.next,
          decoration: InputDecoration(
            labelText: "Email",
            prefixIcon:
                const Icon(Icons.email),
            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
          ),
        ),

        const SizedBox(height: 20),

        TextField(
          controller: password,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            labelText: "Password",
            prefixIcon:
                const Icon(Icons.lock),
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
              onPressed: () {
                setState(() {
                  obscurePassword =
                      !obscurePassword;
                });
              },
            ),
            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
          ),
        ),

        Align(
          alignment:
              Alignment.centerRight,
          child: TextButton(
            onPressed: resetPassword,
            child: const Text(
              "Forgot Password?",
            ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed:
                loading ? null : login,
            style:
                ElevatedButton.styleFrom(
              backgroundColor:
                  primaryColor,
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                        15),
              ),
            ),
            child: loading
                ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                : const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          height: 55,
          child: OutlinedButton.icon(
            onPressed: () {
              // Google Login
            },
            icon: const Icon(
              Icons.g_mobiledata,
              size: 35,
            ),
            label: const Text(
              "Login with Google",
            ),
          ),
        ),

        const SizedBox(height: 20),

        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const RegisterScreen(),
              ),
            );
          },
          child: const Text(
            "Create Account",
          ),
        ),

        const SizedBox(height: 30),
      ],
    ),
  ),
),
    );
  }
}