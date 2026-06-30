import 'package:flutter/material.dart';
import 'package:tripsplit/features/auth/services/auth_service.dart';
import 'verify_email_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmController =
      TextEditingController();

  bool obscure1 = true;
  bool obscure2 = true;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  Future<void> register() async {
    final name =
        nameController.text.trim();
    final email =
        emailController.text.trim();
    final password =
        passwordController.text;
    final confirm =
        confirmController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirm.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Semua field wajib diisi"),
        ),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Password minimal 6 karakter",
          ),
        ),
      );
      return;
    }

    if (password != confirm) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Password tidak sama"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    final result =
        await AuthService().register(
      name: name,
      email: email,
      password: password,
    );

    setState(() {
      isLoading = false;
    });

    if (!mounted) return;

    if (result != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Registrasi berhasil. Silakan verifikasi email Anda.",
        ),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const VerifyEmailScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F1EC),
      appBar: AppBar(
        backgroundColor:
            const Color(0xffF5F1EC),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(25),
        child: Column(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 90,
            ),

            const SizedBox(height: 20),

            const Text(
              'Create Account',
              style: TextStyle(
                fontSize: 30,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Create your TripSplit account',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: nameController,
              decoration:
                  InputDecoration(
                hintText: 'Full Name',
                prefixIcon:
                    const Icon(Icons.person),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  emailController,
              keyboardType:
                  TextInputType.emailAddress,
              decoration:
                  InputDecoration(
                hintText: 'Email',
                prefixIcon:
                    const Icon(Icons.email),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  passwordController,
              obscureText: obscure1,
              decoration:
                  InputDecoration(
                hintText: 'Password',
                prefixIcon:
                    const Icon(Icons.lock),
                suffixIcon:
                    IconButton(
                  icon: Icon(
                    obscure1
                        ? Icons.visibility
                        : Icons
                            .visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscure1 =
                          !obscure1;
                    });
                  },
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  confirmController,
              obscureText: obscure2,
              decoration:
                  InputDecoration(
                hintText:
                    'Confirm Password',
                prefixIcon:
                    const Icon(Icons.lock),
                suffixIcon:
                    IconButton(
                  icon: Icon(
                    obscure2
                        ? Icons.visibility
                        : Icons
                            .visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      obscure2 =
                          !obscure2;
                    });
                  },
                ),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width:
                  double.infinity,
              height: 60,
              child:
                  ElevatedButton(
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(
                          0xffFF6B35),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                                20),
                  ),
                ),
                onPressed:
                    isLoading
                        ? null
                        : register,
                child: isLoading
                    ? const CircularProgressIndicator(
                        color:
                            Colors.white,
                      )
                    : const Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 18,
                          color:
                              Colors.white,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            TextButton(
              onPressed: () {
                Navigator.pop(
                    context);
              },
              child: const Text(
                'Already have an account? Login',
              ),
            ),
          ],
        ),
      ),
    );
  }
}