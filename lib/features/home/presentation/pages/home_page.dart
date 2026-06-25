import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Place Mada'),
        actions: [
          TextButton(
            onPressed: () => context.push('/login'),
            child: const Text('Connexion', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.storefront, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'Bienvenue sur Market Place Mada',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Découvrez les meilleurs produits de Madagascar.',
                textAlign: TextAlign.center,
              ),
            ),
            ElevatedButton(
              onPressed: () => context.push('/login'),
              child: const Text('Se connecter pour commander'),
            ),
          ],
        ),
      ),
    );
  }
}
