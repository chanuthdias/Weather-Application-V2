// screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_v2/user_provider.dart';
import 'package:weather_app_v2/widgets/gradient_background.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;

    return Container(
      decoration: gradientBackground(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                // Clear user data and navigate to login
                Provider.of<UserProvider>(context, listen: false).clearUser();
                context.go('/login');
              },
            ),
            IconButton(
              icon: const Icon(Icons.arrow_circle_right_rounded),
              onPressed: () {
                context.go('/home');
              },
            ),
          ],
        ),
        body:
            user == null
                ? const Center(child: Text('No user data available'))
                : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Center(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.blueAccent,
                          child: Text(
                            user.name[0].toUpperCase(),
                            style: const TextStyle(
                              fontSize: 40,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: const Text('Name'),
                          subtitle: Text(user.name),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.email),
                          title: const Text('Email'),
                          subtitle: Text(user.email),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.lock),
                          title: const Text('Password'),
                          subtitle: Text('*' * user.password.length),
                        ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
