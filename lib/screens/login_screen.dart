import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../auth_service.dart';
import 'dart:ui';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authService = AuthService();
  String errorMessage = '';

  void logIn() async {
      try {
        await authService.logIn(
          emailController.text,
          passwordController.text,
        );
        if (!mounted) return;
        Navigator.pop(context);
      } on FirebaseAuthException catch (e) {
        String text = 'Something went wrong. Please try again.';
        if (e.code == 'invalid-credential') {
          text = 'Incorrect email or password';
        }
        if (e.code == 'invalid-email') {
          text = 'Please enter a valid email';
        }
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(text),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }

    Widget blob(double size, Color color) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                foregroundColor: Color(0xFF0B0B1A),
              ),
              body: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF8B9CFF), Color(0xFFAAB4FF)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -100,
                      left: -100,
                      child: blob(350, Color(0xFF4F5BFF)),
                    ),
                    Positioned(
                      bottom: -120,
                      right: -80,
                      child: blob(300, Color(0x991A1A2E)),
                    ),
                    SafeArea(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(24, kToolbarHeight, 24, 24),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                              child: Container(
                                padding: EdgeInsets.all(28),
                                decoration: BoxDecoration(
                                  color: Color(0x40FFFFFF),
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(color: Color(0x80FFFFFF)),
                                ),
                                child: Column(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Log In',
                                        style: TextStyle(
                                          fontSize: 36,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF0B0B1A),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 24),

                                    TextField(
                                      controller: emailController,
                                      decoration: InputDecoration(labelText: 'Email'),
                                    ),
                                    TextField(
                                      controller: passwordController,
                                      obscureText: true,
                                      decoration: InputDecoration(labelText: 'Password'),
                                    ),
                                    SizedBox(height: 20),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: logIn,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Color(0xFF0B0B1A),
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.symmetric(vertical: 16),
                                          shape: StadiumBorder(),
                                          textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                        ),
                                        child: Text('Log In'),
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Don\'t have an account? ',
                                          style: TextStyle(color: Color(0xFF0B0B1A)),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(builder: (context) => SignupScreen()),
                                            );
                                          },
                                          child: Text(
                                            'Sign Up',
                                            style: TextStyle(
                                              color: Color(0xFF0B0B1A),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}