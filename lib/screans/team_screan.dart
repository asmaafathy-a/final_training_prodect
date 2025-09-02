import 'package:final_project/constants.dart';
import 'package:flutter/material.dart';

class TeamScrean extends StatelessWidget {
  const TeamScrean({super.key});

  @override
  Widget build(BuildContext context) {
    final names = ['Asmaa Fathy', 'Adham Elnagar'];
    final roles = ['Trainee', 'Instructor'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        title: const Text(
          'Team',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(names[index]),
            subtitle: Text(roles[index]),
          );
        },
      ),
    );
  }
}
