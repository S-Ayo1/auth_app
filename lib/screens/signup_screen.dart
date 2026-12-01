import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_screen.dart';
import 'dart:ui';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final dobController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final authService = AuthService();
  bool hidePassword = true;
  bool hideConfirm = true;

  void pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      dobController.text = '${date.day}/${date.month}/${date.year}';
    }
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }

  void signUp() async {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        dobController.text.isEmpty ||
        stateController.text.isEmpty ||
        countryController.text.isEmpty ||
        emailController.text.isEmpty) {
      showMessage('Please fill in all fields');
      return;
    }

    if (passwordController.text != confirmController.text) {
      showMessage('Passwords do not match');
      return;
    }

    try {
      await authService.signUp(
        emailController.text,
        passwordController.text,
      );

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'firstName': firstNameController.text,
        'lastName': lastNameController.text,
        'dateOfBirth': dobController.text,
        'state': stateController.text,
        'country': countryController.text,
        'email': emailController.text,
      });

      await authService.logOut();

      if (!mounted) return;
      showMessage('Account created. Please log in.');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } on FirebaseAuthException catch (e) {
      String text = 'Something went wrong. Please try again.';
      if (e.code == 'weak-password') {
        text = 'Password must be at least 6 characters';
      }
      if (e.code == 'email-already-in-use') {
        text = 'This email is already registered';
      }
      if (e.code == 'invalid-email') {
        text = 'Please enter a valid email';
      }
      if (!mounted) return;
      showMessage(text);
    } catch (e) {
      if (!mounted) return;
      showMessage('Could not save your details. Please try again.');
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
    IconData passwordIcon = Icons.visibility_off;
    if (!hidePassword) {
      passwordIcon = Icons.visibility;
    }

    IconData confirmIcon = Icons.visibility_off;
    if (!hideConfirm) {
      confirmIcon = Icons.visibility;
    }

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
                                'Sign Up',
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0B0B1A),
                                ),
                              ),
                            ),
                            SizedBox(height: 24),

                            TextField(
                              controller: firstNameController,
                              decoration: InputDecoration(labelText: 'First name'),
                            ),
                            TextField(
                              controller: lastNameController,
                              decoration: InputDecoration(labelText: 'Last name'),
                            ),
                            TextField(
                              controller: dobController,
                              readOnly: true,
                              onTap: pickDate,
                              decoration: InputDecoration(
                                labelText: 'Date of birth',
                                suffixIcon: Icon(Icons.calendar_today),
                              ),
                            ),
                            TextField(
                              controller: stateController,
                              decoration: InputDecoration(labelText: 'State'),
                            ),
                            TextField(
                              controller: countryController,
                              decoration: InputDecoration(labelText: 'Country'),
                            ),
                            TextField(
                              controller: emailController,
                              decoration: InputDecoration(labelText: 'Email'),
                            ),
                            TextField(
                              controller: passwordController,
                              obscureText: hidePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                suffixIcon: IconButton(
                                  icon: Icon(passwordIcon),
                                  onPressed: () {
                                    setState(() {
                                      hidePassword = !hidePassword;
                                    });
                                  },
                                ),
                              ),
                            ),
                            TextField(
                              controller: confirmController,
                              obscureText: hideConfirm,
                              decoration: InputDecoration(
                                labelText: 'Confirm password',
                                suffixIcon: IconButton(
                                  icon: Icon(confirmIcon),
                                  onPressed: () {
                                    setState(() {
                                      hideConfirm = !hideConfirm;
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: signUp,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF0B0B1A),
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  shape: StadiumBorder(),
                                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                                child: Text('Sign Up'),
                              ),
                            ),
                            SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Already have an account? ',
                                  style: TextStyle(color: Color(0xFF0B0B1A)),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => LoginScreen()),
                                    );
                                  },
                                  child: Text(
                                    'Log in',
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