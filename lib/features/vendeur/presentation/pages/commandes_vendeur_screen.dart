import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/app/router/app_router.dart';

class CommandesVendeurScreen extends StatelessWidget {
  const CommandesVendeurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(GetCommandesVendeur(authState.user.id));
    }
    
    return Scaffold(
      appBar: AppBar(title: const Text('Commandes Reçues')),
      body: BlocBuilder<VendeurBloc, VendeurState>(
        builder: (context, state) {
          if (state is VendeurLoading) return const Center(child: CircularProgressIndicator());
          if (state is CommandesLoaded) {
            return ListView.builder(
              itemCount: state.commandes.length,
              itemBuilder: (context, index) {
                final commande = state.commandes[index];
                return ListTile(
                  title: Text('Commande #${commande.idCommande}'),
                  subtitle: Text('Statut: ${commande.statut} - Total: ${commande.montantTotal} Ar'),
                  onTap: () {
                    context.push(AppRoutes.vendeur + '/commande-detail', extra: commande);
                  },
                );
              },
            );
          }
          return const Center(child: Text('Erreur ou vide'));
        },
      ),
    );
  }
}
