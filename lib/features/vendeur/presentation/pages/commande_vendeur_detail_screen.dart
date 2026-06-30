import 'package:marketplacemada/core/app_export.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';

class CommandeVendeurDetailScreen extends StatefulWidget {
  final CommandeEntity order;

  const CommandeVendeurDetailScreen({super.key, required this.order});

  @override
  State<CommandeVendeurDetailScreen> createState() => _CommandeVendeurDetailScreenState();
}

class _CommandeVendeurDetailScreenState extends State<CommandeVendeurDetailScreen> {
  final TextEditingController _suiviController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadOrderDetail();
  }

  @override
  void dispose() {
    _suiviController.dispose();
    super.dispose();
  }

  void _loadOrderDetail() {
    context.read<VendeurBloc>().add(GetDetailCommandeEvent(widget.order.idCommande));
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

  void _updateStatutCommande(String nouveauStatut) {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(
            UpdateStatutCommandeEvent(
              idCommande: widget.order.idCommande,
              statut: nouveauStatut,
              idVendeur: authState.user.id,
            ),
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Statut de la commande mis à jour vers: $nouveauStatut'),
          backgroundColor: AppTheme.primary,
        ),
      );
      Navigator.pop(context); // Go back to refresh dashboard/list
    }
  }

  void _updateStatutLivraison(String statutLivraison, {String? numeroSuivi}) {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(
            UpdateStatutLivraisonEvent(
              idCommande: widget.order.idCommande,
              statutLivraison: statutLivraison,
              numeroSuivi: numeroSuivi ?? _suiviController.text.trim(),
              modeLivraison: 'Colis standard',
              adresseLivraison: widget.order.adresseLivraison,
              idVendeur: authState.user.id,
            ),
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Statut de livraison mis à jour : $statutLivraison'),
          backgroundColor: AppTheme.primary,
        ),
      );
      _loadOrderDetail(); // Reload details to reflect new delivery info
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text('Commande #CMD-${widget.order.idCommande.toString().padLeft(4, '0')}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<VendeurBloc, VendeurState>(
        builder: (context, state) {
          if (state is VendeurLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DetailCommandeLoaded) {
            final items = state.items;
            final livraison = state.livraison;
            if (livraison != null && _suiviController.text.isEmpty) {
              _suiviController.text = livraison.numeroSuivi ?? '';
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOrderHeader(),
                    const SizedBox(height: 16),
                    _buildItemsList(items),
                    const SizedBox(height: 16),
                    _buildLivraisonSection(livraison),
                    const SizedBox(height: 16),
                    _buildActionPanel(livraison),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            );
          }

          if (state is VendeurError) {
            return Center(child: Text(state.message));
          }

          return const Center(child: Text('Chargement du détail de la commande...'));
        },
      ),
    );
  }

  Widget _buildOrderHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Résumé de la Commande',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
              ),
              _buildStatusBadge(widget.order.statut),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 12),
          _buildInfoRow('Date de commande',
              '${widget.order.dateCommande.day}/${widget.order.dateCommande.month}/${widget.order.dateCommande.year}'),
          _buildInfoRow('Adresse de livraison', widget.order.adresseLivraison),
          _buildInfoRow('Total Commande', '${_formatPrice(widget.order.montantTotal)} Ar',
              isPrice: true),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isPrice = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF888888), fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isPrice ? FontWeight.w800 : FontWeight.w700,
                color: isPrice ? AppTheme.primary : const Color(0xFF1A1A1A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList(List<Map<String, dynamic>> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Articles commandés',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final produits = item['produits'] as Map<String, dynamic>?;
              final nom = produits?['nom'] as String? ?? 'Produit';

              // Extract image url
              String? imgUrl;
              final imgs = produits?['images_produits'] as List<dynamic>?;
              if (imgs != null && imgs.isNotEmpty) {
                imgUrl = imgs.first['image_url'] as String?;
              }

              final quantite = item['quantite'] as int;
              final prixUnitaire = (item['prix_unitaire'] as num).toDouble();
              final sousTotal = (item['sous_total'] as num).toDouble();

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 50,
                        height: 50,
                        child: imgUrl != null
                            ? CachedNetworkImage(
                                imageUrl: imgUrl,
                                fit: BoxFit.cover,
                                errorWidget: (c, u, e) => Container(color: Colors.grey[200]),
                              )
                            : Container(color: Colors.grey[200]),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nom,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Quantité : $quantite • ${_formatPrice(prixUnitaire)} Ar',
                            style: const TextStyle(fontSize: 11, color: Color(0xFF777777)),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${_formatPrice(sousTotal)} Ar',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.primary),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLivraisonSection(LivraisonEntity? livraison) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Statut de la Livraison',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
          ),
          const SizedBox(height: 12),
          if (livraison == null)
            const Text(
              'Aucune expédition programmée.',
              style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
            )
          else ...[
            _buildInfoRow('Statut livraison', _getLivraisonLabel(livraison.statutLivraison)),
            _buildInfoRow('Mode livraison', livraison.modeLivraison),
            _buildInfoRow('Numéro de suivi', livraison.numeroSuivi ?? 'Non renseigné'),
            if (livraison.dateExpedition != null)
              _buildInfoRow('Date expédition',
                  '${livraison.dateExpedition!.day}/${livraison.dateExpedition!.month}/${livraison.dateExpedition!.year}'),
            if (livraison.dateLivraison != null)
              _buildInfoRow('Date livraison',
                  '${livraison.dateLivraison!.day}/${livraison.dateLivraison!.month}/${livraison.dateLivraison!.year}'),
          ],
        ],
      ),
    );
  }

  Widget _buildActionPanel(LivraisonEntity? livraison) {
    final bool canConfirm = widget.order.statut == 'EN_ATTENTE';
    final bool canShip = widget.order.statut == 'CONFIRMEE' &&
        (livraison == null || livraison.statutLivraison == 'EN_ATTENTE');
    final bool canDeliver =
        widget.order.statut == 'CONFIRMEE' || widget.order.statut == 'EXPEDIEE';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(5), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Actions du vendeur',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
          ),
          const SizedBox(height: 14),

          // 1. Confirmer la commande
          if (canConfirm)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _updateStatutCommande('CONFIRMEE'),
                child: const Text('Confirmer la commande'),
              ),
            ),

          // 2. Formulaire d'expédition
          if (canShip || widget.order.statut == 'CONFIRMEE') ...[
            TextField(
              controller: _suiviController,
              decoration: const InputDecoration(
                labelText: 'Numéro de suivi du colis',
                hintText: 'Ex: COLIS-MADA-9821',
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _updateStatutLivraison('EXPEDIEE');
                  _updateStatutCommande('EXPEDIEE');
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text('Marquer comme Expédiée', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],

          // 3. Marquer comme Livrée
          if (canDeliver &&
              (livraison != null && livraison.statutLivraison == 'EXPEDIEE')) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _updateStatutLivraison('LIVREE');
                  _updateStatutCommande('LIVREE');
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text('Marquer comme Livrée', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],

          // 4. Annuler la commande
          if (widget.order.statut != 'LIVREE' && widget.order.statut != 'ANNULEE') ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _updateStatutCommande('ANNULEE'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.error,
                  side: const BorderSide(color: AppTheme.error),
                ),
                child: const Text('Annuler la commande'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String statut) {
    Color color;
    String label;

    switch (statut) {
      case 'EN_ATTENTE':
        color = const Color(0xFFB8860B);
        label = 'En attente';
        break;
      case 'CONFIRMEE':
        color = AppTheme.primary;
        label = 'Confirmée';
        break;
      case 'EXPEDIEE':
        color = Colors.blue;
        label = 'Expédiée';
        break;
      case 'LIVREE':
        color = Colors.green;
        label = 'Livrée';
        break;
      case 'ANNULEE':
        color = AppTheme.error;
        label = 'Annulée';
        break;
      default:
        color = Colors.grey;
        label = statut;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }

  String _getLivraisonLabel(String status) {
    switch (status) {
      case 'EN_ATTENTE': return 'En préparation';
      case 'EXPEDIEE': return 'En cours de livraison';
      case 'LIVREE': return 'Livrée au client';
      default: return status;
    }
  }
}
