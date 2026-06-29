import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_state.dart';

/// Widget qui écoute [PanierVendorConflict] et affiche une boîte de dialogue
/// proposant de vider le panier ou d'annuler l'ajout.
class PanierVendorConflictHandler extends StatelessWidget {
  final Widget child;

  const PanierVendorConflictHandler({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PanierBloc, PanierState>(
      listenWhen: (prev, curr) => curr is PanierVendorConflict,
      listener: (context, state) {
        if (state is PanierVendorConflict) {
          _showConflictDialog(context, state);
        }
      },
      child: child,
    );
  }

  void _showConflictDialog(BuildContext context, PanierVendorConflict state) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 24),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Changement d\'artisan',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        content: const Text(
          'Votre panier contient déjà des produits d\'un autre artisan.\n\n'
          'Les commandes ne peuvent contenir que les produits d\'un seul artisan.\n\n'
          'Que souhaitez-vous faire ?',
          style: TextStyle(fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              // Recharger pour revenir à PanierLoaded
              context.read<PanierBloc>().add(LoadPanier(state.idClient));
            },
            child: const Text('Annuler', style: TextStyle(fontSize: 14)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              // 1. Vider le panier existant
              context.read<PanierBloc>().add(ClearPanier(state.idClient));
              // 2. Ajouter le nouveau produit (les events Bloc sont séquentiels)
              context.read<PanierBloc>().add(AddToPanier(
                    idClient: state.idClient,
                    idProduit: state.idProduit,
                    quantite: state.quantite,
                  ));
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Vider le panier', style: TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
