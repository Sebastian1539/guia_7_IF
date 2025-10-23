// profile_page.dart
import 'package:flutter/material.dart';
import '../models/user.dart';

class ProfilePage extends StatelessWidget {
  final User? user;
  const ProfilePage({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    final u = user;
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil de usuario')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: u == null
            ? const Center(child: Text('No hay usuario activo'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const CircleAvatar(radius: 36, child: Icon(Icons.person)),
                    const SizedBox(width: 16),
                    Text(u.name, style: Theme.of(context).textTheme.headlineSmall),
                  ]),
                  const SizedBox(height: 20),
                  Text('Teléfono: ${u.phone}'),
                  const SizedBox(height: 8),
                  Text('Correo: ${u.email}'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Edit profile - por implementar si deseas
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Editar perfil - no implementado')));
                    },
                    child: const Text('Editar perfil'),
                  ),
                ],
              ),
      ),
    );
  }
}
