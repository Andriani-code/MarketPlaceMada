import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_event.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_state.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';

class OrdersListScreen extends StatefulWidget {
  const OrdersListScreen({super.key});

  @override
  State<OrdersListScreen> createState() => _OrdersListScreenState();
}

class _OrdersListScreenState extends State<OrdersListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<CommandeEntity> _commandes = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() => setState(() {}));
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
      context.read<CommandeBloc>().add(
            GetCommandesClient(authState.user.id),
          );
    }
  }

  List<CommandeEntity> get _filteredCommandes {
    switch (_tabController.index) {
      case 0:
        return _commandes;
      case 1:
        return _commandes
            .where((c) => c.statut == 'EN_ATTENTE' || c.statut == 'A_VERIFIER')
            .toList();
      case 2:
        return _commandes
            .where((c) => c.statut == 'EXPEDIEE' || c.statut == 'CONFIRMEE')
            .toList();
      case 3:
        return _commandes.where((c) => c.statut == 'LIVREE').toList();
      default:
        return _commandes;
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

  String _statutLabel(String statut) {
    switch (statut) {
      case 'EN_ATTENTE':
        return 'En attente';
      case 'A_VERIFIER':
        return 'À vérifier';
      case 'CONFIRMEE':
        return 'Confirmée';
      case 'EXPEDIEE':
        return 'Expédiée';
      case 'LIVREE':
        return 'Livrée';
      case 'ANNULEE':
        return 'Annulée';
      default:
        return statut;
    }
  }

  BadgeType _statutBadgeType(String statut) {
    switch (statut) {
      case 'EN_ATTENTE':
      case 'A_VERIFIER':
        return BadgeType.warning;
      case 'CONFIRMEE':
      case 'LIVREE':
        return BadgeType.success;
      case 'EXPEDIEE':
        return BadgeType.info;
      case 'ANNULEE':
        return BadgeType.error;
      default:
        return BadgeType.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildTabBar(),
            Expanded(
              child: BlocBuilder<CommandeBloc, CommandeState>(
                builder: (context, state) {
                  if (state is CommandeLoading && _commandes.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is CommandesLoaded) {
                    _commandes = state.commandes;
                  }
                  // Refresh triggered by Pull-to-Refresh via RefreshIndicator
                  if (state is CommandeError && _commandes.isEmpty) {
                    return _buildErrorState(state.message);
                  }

                  final filtered = _filteredCommandes;
                  if (filtered.isEmpty) {
                    return _buildEmptyState();
                  }
                  return RefreshIndicator(
                    onRefresh: () async => _loadCommandes(),
                      child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      physics: const BouncingScrollPhysics(),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) =>
                          _buildOrderCard(filtered[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.pop(),
          ),
          const Expanded(
            child: Text(
              'Mes commandes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF1A1A1A), size: 22),
            onPressed: _loadCommandes,
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: AppTheme.primary,
        unselectedLabelColor: const Color(0xFF888888),
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        indicatorColor: AppTheme.primary,
        indicatorWeight: 2.5,
        isScrollable: true,
        tabs: const [
          Tab(text: 'Toutes'),
          Tab(text: 'En attente'),
          Tab(text: 'Expédiées'),
          Tab(text: 'Livrées'),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long, size: 64, color: Color(0xFFCCCCCC)),
          SizedBox(height: 16),
          Text(
            'Aucune commande',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF888888)),
          ),
          SizedBox(height: 8),
          Text(
            'Vos commandes apparaîtront ici.',
            style: TextStyle(fontSize: 13, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadCommandes,
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(CommandeEntity commande) {
    final statutStr = commande.statut;
    final formattedDate =
        '${commande.dateCommande.day} ${_monthLabel(commande.dateCommande.month)} ${commande.dateCommande.year}';

    return GestureDetector(
      onTap: () => context.push(AppRoutes.orderDetailScreen, extra: commande),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.receipt_long, color: AppTheme.primary, size: 28),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '#CMD-${commande.idCommande.toString().padLeft(4, '0')}',
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                      ),
                      const Spacer(),
                      StatusBadgeWidget(
                        label: _statutLabel(statutStr),
                        type: _statutBadgeType(statutStr),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formattedDate,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        '${_getArticleCount(commande)} article(s)',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        formattedDate,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_formatPrice(commande.montantTotal)} Ar',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.primary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFCCCCCC), size: 20),
          ],
        ),
      ),
    );
  }

  int _getArticleCount(CommandeEntity commande) {
    // Le count n'est pas stocké en BDD, on affiche 0 par défaut
    // TODO: compter via une sous-requête Supabase ou stocker article_count
    return 0;
  }

  String _monthLabel(int month) {
    const months = [
      'Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin',
      'Juil', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc'
    ];
    return months[month - 1];
  }
}
