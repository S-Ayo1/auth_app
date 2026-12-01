import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  String dateOfBirth = '';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    final user = context.read<AuthProvider>().user;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!mounted) return;
    final data = doc.data();
    if (data == null) return;

    setState(() {
      firstNameController.text = data['firstName'] ?? '';
      lastNameController.text = data['lastName'] ?? '';
      stateController.text = data['state'] ?? '';
      countryController.text = data['country'] ?? '';
      dateOfBirth = data['dateOfBirth'] ?? '';
    });
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }

  void saveProfile() async {
    final user = context.read<AuthProvider>().user;
    if (user == null) return;

    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'firstName': firstNameController.text,
        'lastName': lastNameController.text,
        'state': stateController.text,
        'country': countryController.text,
      }, SetOptions(merge: true));

      if (!mounted) return;
      showMessage('Profile saved');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      showMessage('Could not save. Please try again.');
    }
  }

  Widget readOnlyInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Color(0xFF6B7094), fontSize: 13)),
        SizedBox(height: 4),
        Text(value, style: TextStyle(color: Color(0xFF0B0B1A), fontSize: 16)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    String email = '';
    if (user != null) {
      email = '${user.email}';
    }

        return Scaffold(
      backgroundColor: Color(0xFFF4F5FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Color(0xFF0B0B1A),
        title: Text(
          'AuthApp',
          style: TextStyle(
            color: Color(0xFF4F5BFF),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Color(0x144F5BFF),
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profile',
                style: TextStyle(
                  color: Color(0xFF0B0B1A),
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Update your details below.',
                style: TextStyle(color: Color(0xFF6B7094), fontSize: 14),
              ),
              SizedBox(height: 24),
              readOnlyInfo('Email (cannot be changed)', email),
              SizedBox(height: 12),
              readOnlyInfo('Date of birth', dateOfBirth),
              SizedBox(height: 8),
              TextField(
                controller: firstNameController,
                decoration: InputDecoration(labelText: 'First name'),
              ),
              TextField(
                controller: lastNameController,
                decoration: InputDecoration(labelText: 'Last name'),
              ),
              TextField(
                controller: stateController,
                decoration: InputDecoration(labelText: 'State'),
              ),
              TextField(
                controller: countryController,
                decoration: InputDecoration(labelText: 'Country'),
              ),
              SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0B0B1A),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: StadiumBorder(),
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: Text('Save'),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xFF0B0B1A),
                    side: BorderSide(color: Color(0xFF0B0B1A)),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: StadiumBorder(),
                  ),
                  child: Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}