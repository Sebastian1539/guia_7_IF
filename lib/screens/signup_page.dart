// signup_page.dart
import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/user.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '', email = '', phone = '', password = '';
  final db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nombre'),
                onSaved: (v) => name = v!.trim(),
                validator: (v) => v != null && v.isNotEmpty ? null : 'Requerido',
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Correo'),
                onSaved: (v) => email = v!.trim(),
                validator: (v) => v != null && v.contains('@') ? null : 'Email inválido',
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Teléfono'),
                onSaved: (v) => phone = v!.trim(),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                onSaved: (v) => password = v!.trim(),
                validator: (v) => v != null && v.length >= 4 ? null : 'Mínimo 4 caracteres',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final form = _formKey.currentState!;
                  if (form.validate()) {
                    form.save();
                    final existing = await db.getUserByEmail(email);
                    if (existing != null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email ya registrado')));
                      return;
                    }
                    final user = User(name: name, email: email, phone: phone, password: password);
                    await db.insertUser(user);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cuenta creada')));
                    Navigator.pop(context);
                  }
                },
                child: const Text('Registrar'),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
