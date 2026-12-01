import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../auth_provider.dart';
import '../auth_service.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String fullName = '';
  String dateOfBirth = '';
  String userState = '';
  String country = '';

  @override
  void initState() {
    super.initState();
    loadName();
  }

  void loadName() async {
    final user = context.read<AuthProvider>().user;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!mounted) return;
    final data = doc.data();
    if (data == null) return;

    String firstName = data['firstName'] ?? '';
    String lastName = data['lastName'] ?? '';

    setState(() {
      fullName = '$firstName $lastName';
      dateOfBirth = data['dateOfBirth'] ?? '';
      userState = data['state'] ?? '';
      country = data['country'] ?? '';
    });
  }

  Widget infoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Text(label, style: TextStyle(color: Color(0xFF6B7094), fontSize: 13)),
          SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: Color(0xFF0B0B1A),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

    @override
    Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    String email = '';
    if (user != null) {
      email = '${user.email}';
    }

    String initials = '';
    for (final part in fullName.trim().split(' ')) {
      if (part.isNotEmpty) {
        initials += part[0];
      }
    }
    initials = initials.toUpperCase();

    return Scaffold(
      backgroundColor: Color(0xFFF4F5FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'AuthApp',
          style: TextStyle(
            color: Color(0xFF4F5BFF),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: OutlinedButton(
              onPressed: () {
                AuthService().logOut();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Color(0xFF0B0B1A),
                side: BorderSide(color: Color(0xFF0B0B1A)),
                shape: StadiumBorder(),
              ),
              child: Text('Log Out'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4F5BFF), Color(0xFF8B9CFF)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0x40FFFFFF),
                    child: Text(
                      initials,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back',
                          style: TextStyle(color: Color(0xD9FFFFFF), fontSize: 14),
                        ),
                        SizedBox(height: 4),
                        Text(
                          fullName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          email,
                          style: TextStyle(color: Color(0xD9FFFFFF), fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfileScreen()),
                      );
                      if (!mounted) return;
                      loadName();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(0xFF0B0B1A),
                      elevation: 0,
                      shape: StadiumBorder(),
                    ),
                    child: Text('Edit'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            infoTile('Date of birth', dateOfBirth),
            SizedBox(height: 16),
            infoTile('State', userState),
            SizedBox(height: 16),
            infoTile('Country', country),
          ],
        ),
      ),
    );
  }
}