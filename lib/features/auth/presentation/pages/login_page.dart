import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_mada/config/di/di.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_event.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_state.dart';
import 'package:market_place_mada/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:market_place_mada/features/auth/presentation/widgets/social_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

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
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Image.asset('assets/logos/logo.png', height: 100),
                    const SizedBox(height: 40),
                    SocialButton(
                      text: 'Continuer avec Google',
                      iconPath: 'assets/logos/google_logo.png', // À ajouter
                      onPressed: () {},
                    ),
                    const SizedBox(height: 16),
                    SocialButton(
                      text: 'Continuer avec Facebook',
                      iconPath: 'assets/logos/facebook_logo.png', // À ajouter
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text('ou'),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      label: 'Email',
                      icon: Icons.email,
                      controller: emailController,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: 'Mot de passe',
                      icon: Icons.lock,
                      isPassword: true,
                      controller: passwordController,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text('Mot de passe oublié ?'),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E4D2B),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: state.status == AuthStatus.authenticating
                            ? null
                            : () {
                                context.read<AuthBloc>().add(
                                      AuthSignInRequested(
                                        email: emailController.text.trim(),
                                        password: passwordController.text.trim(),
                                      ),
                                    );
                              },
                        child: const Text('Se connecter', style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => context.push('/signup'),
                      child: const Text("Vous n'avez pas de compte ? S'inscrire"),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
