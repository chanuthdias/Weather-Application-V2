import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_v2/core/app_states.dart';
import 'package:weather_app_v2/widgets/gradient_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _imageFile;

  Future<void> _pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() => _imageFile = File(pickedImage.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AppStates>(context).user;

    return Scaffold(
      body: Container(
        decoration: gradientBackground(),
        child: Center(
          child: Column(
            children: [
              AppBar(
                title: const Text('Profile'),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () async {
                      final appStates = Provider.of<AppStates>(
                        context,
                        listen: false,
                      );
                      await appStates.logout();
                      if (mounted) context.go('/login');
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.home_rounded),
                    onPressed: () => context.go('/home'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_a_photo),
                    onPressed: _pickImage,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.blueAccent,
                        backgroundImage:
                            _imageFile != null ? FileImage(_imageFile!) : null,
                        child:
                            _imageFile == null
                                ? Text(
                                  user?.name?[0].toUpperCase() ?? '?',
                                  style: const TextStyle(
                                    fontSize: 40,
                                    color: Colors.white,
                                  ),
                                )
                                : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: const Text('Name'),
                        subtitle: Text(user?.name ?? 'Not provided'),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('Email'),
                        subtitle: Text(user?.email ?? 'Not provided'),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.lock),
                        title: const Text('Password'),
                        subtitle: Text(
                          user?.password != null
                              ? '*' * user!.password!.length
                              : 'Not provided',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
