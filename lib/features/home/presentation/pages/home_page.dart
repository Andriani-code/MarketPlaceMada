import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_event.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final bool isAuthenticated = state.status == AuthStatus.authenticated;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Market Place Mada'),
            actions: [
              if (!isAuthenticated)
                TextButton(
                  onPressed: () => context.push('/login'),
                  child: const Text('Connexion', style: TextStyle(color: Colors.white)),
                )
              else
                TextButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(AuthSignOutRequested());
                  },
                  child: const Text('Déconnexion', style: TextStyle(color: Colors.white)),
                ),
            ],
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.storefront, size: 100, color: Colors.blue),
                const SizedBox(height: 20),
                Text(
                  isAuthenticated 
                    ? 'Ravi de vous revoir !' 
                    : 'Bienvenue sur Market Place Mada',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    'Découvrez les meilleurs produits de Madagascar.',
                    textAlign: TextAlign.center,
                  ),
                ),
                if (!isAuthenticated)
                  ElevatedButton(
                    onPressed: () => context.push('/login'),
                    child: const Text('Se connecter pour commander'),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
