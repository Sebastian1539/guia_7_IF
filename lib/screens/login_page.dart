// login_page.dart
import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/user.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool loading = false;
  final db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const CircleAvatar(radius: 60, child: Icon(Icons.add, size: 60)),
              const SizedBox(height: 20),
              Text('First Aid App', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Correo electrónico'),
                      keyboardType: TextInputType.emailAddress,
                      onSaved: (v) => email = v!.trim(),
                      validator: (v) => v != null && v.contains('@') ? null : 'Email inválido',
                    ),
                    const SizedBox(height: 10),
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
                          setState(() => loading = true);
                          final user = await db.getUserByEmail(email);
                          await Future.delayed(const Duration(milliseconds: 400));
                          setState(() => loading = false);
                          if (user != null && user.password == password) {
                            // navegar a home, pasando usuario
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage(currentUser: user)));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Credenciales incorrectas')));
                          }
                        }
                      },
                      child: loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Entrar'),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/signup'),
                      child: const Text('Crear cuenta'),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
