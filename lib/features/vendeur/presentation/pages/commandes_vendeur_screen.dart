import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

class CommandesVendeurScreen extends StatefulWidget {
  const CommandesVendeurScreen({super.key});

  @override
  State<CommandesVendeurScreen> createState() => _CommandesVendeurScreenState();
}

class _CommandesVendeurScreenState extends State<CommandesVendeurScreen> {
  @override
  void initState() {
    super.initState();
    _loadCommandes();
  }

  void _loadCommandes() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(GetCommandesVendeur(authState.user.id));
    }
  }

  String _formatPrice(double price) {
    final p = price.toInt();
    if (p >= 1000) {
      final thousands = p ~/ 1000;
      final remainder = p % 1000;
      if (remainder == 0) return '$thousands 000';
      return '$thousands ${remainder.toString().padLeft(3, '0')}';
    }
    return '$p';
  }

  Color _statutColor(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return const Color(0xFFB8860B);
      case 'CONFIRMEE': return AppTheme.primary;
      case 'EXPEDIEE': return Colors.blue;
      case 'LIVREE': return Colors.green;
      case 'ANNULEE': return AppTheme.error;
      default: return Colors.grey;
    }
  }

  String _statutLabel(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return 'En attente';
      case 'CONFIRMEE': return 'Confirmée';
      case 'EXPEDIEE': return 'Expédiée';
      case 'LIVREE': return 'Livrée';
      case 'ANNULEE': return 'Annulée';
      default: return statut;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VendeurBloc, VendeurState>(
      listenWhen: (prev, curr) => curr is VendeurActionSuccess,
      listener: (context, state) => _loadCommandes(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Commandes Reçues')),
        body: RefreshIndicator(
          onRefresh: () async => _loadCommandes(),
          child: BlocBuilder<VendeurBloc, VendeurState>(
            builder: (context, state) {
              if (state is VendeurLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is CommandesLoaded) {
                final commandes = state.commandes;
                if (commandes.isEmpty) {
                  return ListView(
                    children: const [
                      SizedBox(height: 120),
                      Center(
                        child: Column(
                          children: [
                            Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('Aucune commande reçue', style: TextStyle(fontSize: 16, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: commandes.length,
                  itemBuilder: (context, index) {
                    final cmd = commandes[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        title: Text(
                          'Commande #CMD-${cmd.idCommande.toString().padLeft(4, '0')}',
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              Text('${_formatPrice(cmd.montantTotal)} Ar',
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.primary)),
                              const SizedBox(width: 8),
                              Text('• ${cmd.adresseLivraison}',
                                style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                            ],
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _statutColor(cmd.statut).withAlpha(15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: _statutColor(cmd.statut).withAlpha(40)),
                          ),
                          child: Text(
                            _statutLabel(cmd.statut),
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: _statutColor(cmd.statut)),
                          ),
                        ),
                        onTap: () {
                          context.push(AppRoutes.vendeur + '/commande-detail', extra: cmd);
                        },
                      ),
                    );
                  },
                );
              }
              return const Center(child: Text('Erreur ou vide'));
            },
          ),
        ),
      ),
    );
  }
}