import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

class MesProduitsScreen extends StatelessWidget {
  const MesProduitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(LoadMesProduits(authState.user.id));
    }
    
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Produits')),
      body: BlocBuilder<VendeurBloc, VendeurState>(
        builder: (context, state) {
          if (state is VendeurLoading) return const Center(child: CircularProgressIndicator());
          if (state is MesProduitsLoaded) {
            return ListView.builder(
              itemCount: state.produits.length,
              itemBuilder: (context, index) {
                final produit = state.produits[index];
                return ListTile(
                  title: Text(produit.nom),
                  subtitle: Text('${produit.prix} Ar - Stock: ${produit.stock}'),
                  onTap: () { /* Navigate to edit */ },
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
