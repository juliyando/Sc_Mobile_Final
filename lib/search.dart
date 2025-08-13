import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          "Study Club",
          style: GoogleFonts.michroma(
            color: const Color.fromARGB(255, 255, 196, 0),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          decoration: InputDecoration(
            hintText: "Cari...",
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (value) {
            setState(() {
              query = value;
            });
          },
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/');
              },
              child: const Icon(Icons.home, size: 30, color: Colors.grey),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/search');
              },
              child: const Icon(
                Icons.search,
                size: 30,
                color: Color.fromARGB(255, 255, 196, 0),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: const Icon(Icons.person, size: 30, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
