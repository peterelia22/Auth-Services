import 'package:flutter/material.dart';

import '../../../auth/domain/entitites/user_entity.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.emoji_emotions_outlined,
              size: 72,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome, ${user.name}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              user.email,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
