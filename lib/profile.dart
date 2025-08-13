import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Profile extends StatelessWidget {
  final String title;
  const Profile({super.key, required this.title});

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const AlertDialog(
          title: Text("Berhasil"),
          content: Text("Data berhasil diubah"),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          "Study Club",
          style: GoogleFonts.michroma(
            color: Color.fromARGB(255, 255, 196, 0),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    "Profile",
                    style: GoogleFonts.staatliches(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Stack(
                    children: [
                      const CircleAvatar(
                        backgroundImage: AssetImage('assets/images/aku.jpg'),
                        radius: 80,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withOpacity(0.7),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(
                            Icons.edit,
                            color: Color.fromARGB(255, 255, 196, 0),
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Text(
              "Nama",
              style: GoogleFonts.staatliches(fontSize: 25, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Juliyando Akbar",
                  style: GoogleFonts.michroma(fontSize: 15),
                ),
                const Icon(Icons.edit, color: Colors.grey),
              ],
            ),
            const Divider(),

            const SizedBox(height: 20),
            Text(
              "Telepon",
              style: GoogleFonts.staatliches(fontSize: 25, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("08163264933", style: GoogleFonts.michroma(fontSize: 15)),
                const Icon(Icons.edit, color: Colors.grey),
              ],
            ),
            const Divider(),

            const SizedBox(height: 20),
            Text(
              "Tentang",
              style: GoogleFonts.staatliches(fontSize: 25, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Hanya orang random yang sedang lewat dan melihat",
                    style: GoogleFonts.michroma(fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.edit, color: Colors.grey),
              ],
            ),
            const Divider(),

            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _showDialog(context),
                child: const Text(
                  "Update Profil",
                  style: TextStyle(color: Color.fromARGB(255, 255, 196, 0)),
                ),
              ),
            ),
          ],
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
              child: const Icon(Icons.search, size: 30, color: Colors.grey),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: const Icon(
                Icons.person,
                size: 30,
                color: Color.fromARGB(255, 255, 196, 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
