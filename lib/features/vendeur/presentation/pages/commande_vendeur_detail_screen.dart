import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

class CommandeVendeurDetailScreen extends StatefulWidget {
  final CommandeEntity order;
  const CommandeVendeurDetailScreen({super.key, required this.order});

  @override
  State<CommandeVendeurDetailScreen> createState() => _CommandeVendeurDetailScreenState();
}

class _CommandeVendeurDetailScreenState extends State<CommandeVendeurDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<VendeurBloc>().add(GetDetailCommande(widget.order.idCommande));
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

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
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
    return Scaffold(
      appBar: AppBar(title: Text('Commande #CMD-${widget.order.idCommande.toString().padLeft(4, '0')}')),
      body: BlocBuilder<VendeurBloc, VendeurState>(
        builder: (context, state) {
          if (state is VendeurLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          LivraisonEntity? livraison;
          if (state is DetailCommandeLoaded) {
            livraison = state.livraison;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoSection(),
                const SizedBox(height: 16),
                _buildStatusSection(livraison),
                const SizedBox(height: 16),
                if (livraison != null) _buildDeliverySection(livraison),
                if (livraison != null) const SizedBox(height: 16),
                _buildClientSection(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informations commande', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          _infoRow('Date', _formatDate(widget.order.dateCommande)),
          _infoRow('Montant total', '${_formatPrice(widget.order.montantTotal)} Ar'),
          _infoRow('Adresse livraison', widget.order.adresseLivraison),
          _infoRow('Statut', _statutLabel(widget.order.statut)),
          if (widget.order.idPaiement != null)
            _infoRow('Paiement #', widget.order.idPaiement.toString()),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF888888))),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusSection(LivraisonEntity? livraison) {
    final authState = context.read<AuthBloc>().state;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Statut commande', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: widget.order.statut,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            items: ['EN_ATTENTE', 'CONFIRMEE', 'EXPEDIEE', 'LIVREE', 'ANNULEE']
                .map((s) => DropdownMenuItem(
                      value: s,
                      child: Row(
                        children: [
                          Container(
                            width: 10, height: 10,
                            decoration: BoxDecoration(color: _statutColor(s), shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 8),
                          Text(_statutLabel(s)),
                        ],
                      ),
                    ))
                .toList(),
            onChanged: (newStatut) {
              if (newStatut != null && newStatut != widget.order.statut && authState is AuthAuthenticated) {
                context.read<VendeurBloc>().add(
                  UpdateStatutCommande(widget.order.idCommande, newStatut, authState.user.id),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Statut mis à jour : ${_statutLabel(newStatut)}'), backgroundColor: Colors.green),
                );
              }
            },
          ),
          if (livraison != null) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            const Text('Statut livraison', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: livraison.statutLivraison,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
              items: ['EN_ATTENTE', 'EN_COURS', 'EXPEDIEE', 'LIVREE', 'ECHOUEE']
                  .map((s) => DropdownMenuItem(value: s, child: Text(_livraisonLabel(s))))
                  .toList(),
              onChanged: (newStatut) {
                if (newStatut != null && newStatut != livraison.statutLivraison) {
                  context.read<VendeurBloc>().add(
                    UpdateStatutLivraisonEvent(livraison.idLivraison, newStatut),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Livraison : ${_livraisonLabel(newStatut)}'), backgroundColor: Colors.blue),
                  );
                }
              },
            ),
          ],
        ],
      ),
    );
  }

  String _livraisonLabel(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return 'En attente';
      case 'EN_COURS': return 'En cours';
      case 'EXPEDIEE': return 'Expédiée';
      case 'LIVREE': return 'Livrée';
      case 'ECHOUEE': return 'Échouée';
      default: return statut;
    }
  }

  Widget _buildDeliverySection(LivraisonEntity livraison) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Détails livraison', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          _infoRow('Mode', livraison.modeLivraison),
          _infoRow('Adresse', livraison.adresseLivraison),
          if (livraison.numeroSuivi != null) _infoRow('N° Suivi', livraison.numeroSuivi!),
          if (livraison.dateExpedition != null) _infoRow('Expédié le', _formatDate(livraison.dateExpedition!)),
          if (livraison.dateLivraisonPrevue != null)
            _infoRow('Prévue le', _formatDate(livraison.dateLivraisonPrevue!)),
          if (livraison.dateLivraison != null) _infoRow('Livrée le', _formatDate(livraison.dateLivraison!)),
        ],
      ),
    );
  }

  Widget _buildClientSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Client', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          _infoRow('ID Client', widget.order.idClient),
        ],
      ),
    );
  }
}