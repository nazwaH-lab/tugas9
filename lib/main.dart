import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tugas9/homepage.dart';
import 'package:tugas9/login.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Autentikasi',
      debugShowCheckedModeBanner: false,
      home: Autentikasi(),
    );
  }
}

class Autentikasi extends StatelessWidget {
  const Autentikasi({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), 
      builder: (context, snapshot) {
        if(snapshot.hasData){
          //arahkan ke halaman homepage
          return HomePage();

        }
        //arahkan ke halamn login
        return Login();
      },
    );
  }
}