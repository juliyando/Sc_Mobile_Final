import 'package:flutter/material.dart';
import 'package:study_club/search.dart';
import 'profile.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        '/': (context) => const Home (title: ''),
        '/profile': (context) => const Profile (title: ''),
        '/search': (context) => const Search ()
      },
    );
  }
}