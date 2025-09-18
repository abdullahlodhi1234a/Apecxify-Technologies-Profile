import 'package:flutter/material.dart';

void main() {
  runApp(const ApeecifyApp());
}

class ApeecifyApp extends StatelessWidget {
  const ApeecifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Apexcify Technologies Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100, 
      appBar: AppBar(
        title: const Text("Apexcify Technologies"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent, 
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2196F3), // Blue
              Color(0xFF64B5F6), // Light Blue
              Color(0xFFE3F2FD), // Very Light Blue
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Profile Image
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/DSC_0399.JPG'),
              ),
              const SizedBox(height: 20),

              // Name
              const Text(
                "Abdullah Lodhi",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, 
                ),
              ),

              // Email
              const Text(
                "abdullahlodhi31@gmail.com",
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(179, 251, 244, 244), 
                ),
              ),
              const SizedBox(height: 20),

              // Bio
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(176, 251, 244, 244), 
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: const Text(
                  "Passionate Flutter developer at Apeecify Technologies. "
                  "Loves building modern mobile applications with clean UI and great UX.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 30),

              // Info ListTiles
              Card(
                child: const ListTile(
                  leading: Icon(Icons.work, color: Colors.blue),
                  title: Text("Role"),
                  subtitle: Text("Flutter Developer"),
                ),
              ),
              Card(
                child: const ListTile(
                  leading: Icon(Icons.location_on, color: Colors.redAccent),
                  title: Text("Location"),
                  subtitle: Text("Lahore, Pakistan"),
                ),
              ),
            ],
          ),
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          // No edit functionality
        },
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}
