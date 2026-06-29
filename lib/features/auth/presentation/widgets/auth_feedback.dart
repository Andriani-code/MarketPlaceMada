import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/app/theme/app_theme.dart';

void showAuthErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: AppTheme.error,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(16),
    ),
  );
}

Future<void> showEmailConfirmationDialog(
  BuildContext context, {
  required String email,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text(
        'Confirmez votre email',
        style: TextStyle(fontWeight: FontWeight.w800),
      ),
      content: Text(
        'Un email de confirmation a été envoyé à $email.\n\n'
        'Cliquez sur le lien reçu avant de vous connecter.',
        style: const TextStyle(fontSize: 14, height: 1.4),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            context.go(AppRoutes.loginScreen);
          },
          child: const Text('Aller à la connexion'),
        ),
      ],
    ),
  );
}
