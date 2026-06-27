import 'package:flutter/material.dart';

void showAuthModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Connexion requise'),
      content: const Text('Veuillez vous connecter pour continuer.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            // Navigator.pushNamed(context, AppRoutes.signInScreen);
          },
          child: const Text('Se connecter'),
        ),
      ],
    ),
  );
}
