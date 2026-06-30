import 'package:marketplacemada/core/app_export.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

class CommandesVendeurScreen extends StatefulWidget {
  const CommandesVendeurScreen({super.key});

  @override
  State<CommandesVendeurScreen> createState() => _CommandesVendeurScreenState();
}

class _CommandesVendeurScreenState extends State<CommandesVendeurScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _loadCommandes();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadCommandes() {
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
      appBar: AppBar(
        title: const Text('Commandes Reçues'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppTheme.primary,
          unselectedLabelColor: const Color(0xFF888888),
          indicatorColor: AppTheme.primary,
          tabs: const [
            Tab(text: 'Toutes'),
            Tab(text: 'En attente'),
            Tab(text: 'Confirmées'),
            Tab(text: 'Expédiées'),
            Tab(text: 'Livrées'),
          ],
        ),
      ),
      body: BlocBuilder<VendeurBloc, VendeurState>(
        builder: (context, state) {
          if (state is VendeurLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          List<CommandeEntity> orders = [];
          if (state is VendeurDashboardLoaded) {
            orders = state.commandes;
          }

          if (orders.isEmpty) {
            return RefreshIndicator(
              onRefresh: () async => _loadCommandes(),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.assignment_outlined, size: 64, color: Color(0xFFCCCCCC)),
                    SizedBox(height: 16),
                    Text(
                      'Aucune commande pour le moment',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF888888)),
                    ),
                  ],
                ),
              ),
            );
          }

          return TabBarView(
            controller: _tabController,
            children: [
              _buildOrdersList(orders),
              _buildOrdersList(orders.where((o) => o.statut == 'EN_ATTENTE').toList()),
              _buildOrdersList(orders.where((o) => o.statut == 'CONFIRMEE').toList()),
              _buildOrdersList(orders.where((o) => o.statut == 'EXPEDIEE').toList()),
              _buildOrdersList(orders.where((o) => o.statut == 'LIVREE').toList()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrdersList(List<CommandeEntity> filteredOrders) {
    if (filteredOrders.isEmpty) {
      return RefreshIndicator(
        onRefresh: () async => _loadCommandes(),
        child: const Center(
          child: Text(
            'Aucune commande dans cette catégorie.',
            style: TextStyle(color: Color(0xFF888888), fontSize: 14),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => _loadCommandes(),
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: filteredOrders.length,
        itemBuilder: (context, index) {
          final order = filteredOrders[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(5),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Commande #CMD-${order.idCommande.toString().padLeft(4, '0')}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                  ),
                  _buildStatusBadge(order.statut),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Client ID: ${order.idClient.substring(0, 8)}...',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF777777)),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Adresse: ${order.adresseLivraison}',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF777777)),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${order.dateCommande.day}/${order.dateCommande.month}/${order.dateCommande.year}',
                          style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA)),
                        ),
                        Text(
                          '${_formatPrice(order.montantTotal)} Ar',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              onTap: () {
                context.push(AppRoutes.vendeur + '/commande-detail', extra: order);
              },
            ),
          );
        },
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
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
