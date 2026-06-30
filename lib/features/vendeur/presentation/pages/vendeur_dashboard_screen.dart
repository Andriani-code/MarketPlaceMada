import 'package:marketplacemada/core/app_export.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

class VendeurDashboardScreen extends StatefulWidget {
  const VendeurDashboardScreen({super.key});

  @override
  State<VendeurDashboardScreen> createState() => _VendeurDashboardScreenState();
}

class _VendeurDashboardScreenState extends State<VendeurDashboardScreen> {
  @override
  void initState() {
    super.initState();
    _tryLoadDashboard();
  }

  void _tryLoadDashboard() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<VendeurBloc>().add(GetVendeurDashboard(authState.user.id));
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, authState) {
            if (authState is AuthAuthenticated) {
              context.read<VendeurBloc>().add(GetVendeurDashboard(authState.user.id));
            }
          },
          child: RefreshIndicator(
            onRefresh: () async => _tryLoadDashboard(),
            child: BlocBuilder<VendeurBloc, VendeurState>(
              builder: (context, state) {
                if (state is VendeurLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is VendeurDashboardLoaded) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          _buildHeader(context),
                          const SizedBox(height: 20),
                          _buildStatsGrid(state.stats),
                          const SizedBox(height: 20),
                          _buildChart(state.stats.ventesParJour),
                          const SizedBox(height: 20),
                          _buildActionButtons(context),
                          const SizedBox(height: 24),
                          _buildRecentOrders(context, state.commandes),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  );
                }

                if (state is VendeurError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline_rounded, size: 48, color: Colors.red),
                          const SizedBox(height: 12),
                          Text(state.message, textAlign: TextAlign.center),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _tryLoadDashboard,
                            child: const Text('Réessayer'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return const Center(child: Text("Chargement de l'espace vendeur..."));
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    String name = "Ma Boutique";
    if (authState is AuthAuthenticated) {
      name = "Boutique de ${authState.user.prenom}";
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const Text(
              'Tableau de bord Vendeur',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF777777),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        // Switch back to client profile button
        InkWell(
          onTap: () {
            context.pop();
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.primary.withAlpha(50)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(5),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomIconWidget(
                  iconName: 'person_outlined',
                  color: AppTheme.primary,
                  size: 16,
                ),
                const SizedBox(width: 6),
                const Text(
                  'Profil client',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(VenteStatEntity stats) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardWidth = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildStatCard(
              width: cardWidth,
              title: "Ventes",
              value: "${_formatPrice(stats.chiffreAffaires)} Ar",
              iconName: 'payments_outlined',
              iconColor: AppTheme.primary,
              bgColor: AppTheme.primaryContainer,
            ),
            _buildStatCard(
              width: cardWidth,
              title: "Commandes",
              value: "${stats.nombreCommandes} reçues",
              iconName: 'shopping_bag_outlined',
              iconColor: AppTheme.accent,
              bgColor: AppTheme.accentLight,
            ),
            _buildStatCard(
              width: cardWidth,
              title: "Produits",
              value: "${stats.nombreProduits} articles",
              iconName: 'store_outlined',
              iconColor: Colors.blue,
              bgColor: Colors.blue.withAlpha(20),
            ),
            _buildStatCard(
              width: cardWidth,
              title: "Stock bas / Rupture",
              value: "${stats.produitsRupture} alertes",
              iconName: 'warning_amber_rounded',
              iconColor: AppTheme.error,
              bgColor: AppTheme.errorLight,
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required double width,
    required String title,
    required String value,
    required String iconName,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(8),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: iconName,
                color: iconColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChart(Map<String, double> data) {
    final double maxVal = data.values.fold(1.0, (prev, element) => element > prev ? element : prev);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(6),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ventes de la semaine',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.entries.map((entry) {
                final heightFactor = maxVal > 0 ? (entry.value / maxVal) : 0.0;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          entry.value > 0 ? '${(entry.value / 1000).toStringAsFixed(0)}k' : '',
                          style: const TextStyle(fontSize: 8, color: Color(0xFF999999)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      width: 14,
                      height: (heightFactor * 80).clamp(4.0, 80.0),
                      decoration: BoxDecoration(
                        color: entry.value > 0 ? AppTheme.primary : const Color(0xFFE5E5E5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF777777),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            context,
            label: "Ajouter Produit",
            iconName: 'add_box_outlined',
            color: AppTheme.primary,
            onTap: () {
              context.push(AppRoutes.vendeur + '/produit-form');
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            context,
            label: "Mes Produits",
            iconName: 'inventory_2_outlined',
            color: Colors.blue,
            onTap: () {
              context.push(AppRoutes.vendeur + '/mes-produits');
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            context,
            label: "Commandes",
            iconName: 'list_alt_rounded',
            color: AppTheme.accent,
            onTap: () {
              context.push(AppRoutes.vendeur + '/commandes');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required String iconName,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(5),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: iconName,
                color: color,
                size: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrders(BuildContext context, List<CommandeEntity> orders) {
    final recentOrders = orders.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Commandes récentes',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
            if (orders.length > 3)
              TextButton(
                onPressed: () {
                  context.push(AppRoutes.vendeur + '/commandes');
                },
                child: const Text('Voir tout'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (recentOrders.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Aucune commande reçue pour le moment.',
                style: TextStyle(color: Color(0xFF888888), fontSize: 13),
              ),
            ),
          )
        else
          ...recentOrders.map((order) => _buildOrderCard(context, order)),
      ],
    );
  }

  Widget _buildOrderCard(BuildContext context, CommandeEntity order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(5),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        title: Text(
          'Commande #CMD-${order.idCommande.toString().padLeft(4, '0')}',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              '${order.adresseLivraison} • ${_formatPrice(order.montantTotal)} Ar',
              style: const TextStyle(fontSize: 11, color: Color(0xFF777777)),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getStatutColor(order.statut).withAlpha(15),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: _getStatutColor(order.statut).withAlpha(40)),
          ),
          child: Text(
            _getStatutLabel(order.statut),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: _getStatutColor(order.statut),
            ),
          ),
        ),
        onTap: () {
          context.push(AppRoutes.vendeur + '/commande-detail', extra: order);
        },
      ),
    );
  }

  Color _getStatutColor(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return const Color(0xFFB8860B);
      case 'CONFIRMEE': return AppTheme.primary;
      case 'EXPEDIEE': return Colors.blue;
      case 'LIVREE': return Colors.green;
      case 'ANNULEE': return AppTheme.error;
      default: return Colors.grey;
    }
  }

  String _getStatutLabel(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return 'En attente';
      case 'CONFIRMEE': return 'Confirmée';
      case 'EXPEDIEE': return 'Expédiée';
      case 'LIVREE': return 'Livrée';
      case 'ANNULEE': return 'Annulée';
      default: return statut;
    }
  }
}
