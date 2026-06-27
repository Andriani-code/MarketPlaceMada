import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.text,
    required this.iconPath,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 400,  // Le bouton fera AU MOINS 180px de large
        maxWidth: 450,  // Le bouton fera AU MAXIMUM 320px de large
        minHeight: 48,  // Le bouton fera AU MOINS 48px de haut
      ),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Image.asset(iconPath, height: 24),
        label: Text(text, style: const TextStyle(color: Colors.black)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }



}
