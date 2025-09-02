import 'package:final_project/screans/login_screan.dart';
import 'package:final_project/screans/team_screan.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScrean extends StatelessWidget {
  const ProfileScrean({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(user?.email?.substring(0, 1).toUpperCase() ?? 'U'),
            ),
            const SizedBox(height: 12),
            Text(
              user?.email ?? 'Not logged',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScrean()),
                );
              },
              child: const Text('Logout'),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Team'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TeamScrean()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
