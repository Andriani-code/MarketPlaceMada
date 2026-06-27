import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_mada/config/di/di.dart';
import 'package:market_place_mada/features/auth/data/enums/user_role.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_event.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_state.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  UserRole selectedRole = UserRole.client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.authenticated) {
            context.go('/');
          } else if (state.status == AuthStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'Une erreur est survenue')),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text('Inscription')),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  TextField(controller: nomController, decoration: const InputDecoration(labelText: 'Nom')),
                  TextField(controller: prenomController, decoration: const InputDecoration(labelText: 'Prénom')),
                  DropdownButtonFormField<UserRole>(
                    value: selectedRole,
                    items: UserRole.values
                        .where((r) => r != UserRole.admin)
                        .map((r) => DropdownMenuItem(value: r, child: Text(r.name.toUpperCase())))
                        .toList(),
                    onChanged: (v) => setState(() => selectedRole = v!),
                  ),
                  TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
                  TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Mot de passe'), obscureText: true),
                  ElevatedButton(
                    onPressed: () => context.read<AuthBloc>().add(
                      AuthSignUpRequested(
                        email: emailController.text.trim(),
                        password: passwordController.text.trim(),
                        nom: nomController.text.trim(),
                        prenom: prenomController.text.trim(),
                        role: selectedRole,
                      ),
                    ),
                    child: const Text("S'inscrire"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
