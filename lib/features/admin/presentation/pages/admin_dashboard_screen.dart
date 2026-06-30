import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminDashboard());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Admin', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
      ),
      body: BlocConsumer<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AdminDashboardLoaded) {
            final s = state.stats;
            return RefreshIndicator(
              onRefresh: () async => context.read<AdminBloc>().add(LoadAdminDashboard()),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tableau de bord', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 20),
                    _buildStatGrid(s),
                    const SizedBox(height: 24),
                    _buildQuickActions(context),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildStatGrid(Map<String, dynamic> s) {
    final stats = <_StatItem>[
      _StatItem('Utilisateurs', '${s['totalUsers'] ?? 0}', Icons.people, const Color(0xFF2A5F2A)),
      _StatItem('Vendeurs', '${s['totalVendeurs'] ?? 0}', Icons.store, const Color(0xFFF5A623)),
      _StatItem('En attente', '${s['vendeursEnAttente'] ?? 0}', Icons.hourglass_empty, const Color(0xFFE74C3C)),
      _StatItem('Produits', '${s['totalProduits'] ?? 0}', Icons.inventory, const Color(0xFF2A5F2A)),
      _StatItem('Commandes', '${s['totalCommandes'] ?? 0}', Icons.receipt_long, const Color(0xFF2980B9)),
      _StatItem('Avis', '${s['totalAvis'] ?? 0}', Icons.star, const Color(0xFFF5A623)),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: stats.map((stat) {
        return Container(
          width: (MediaQuery.of(context).size.width - 44) / 2,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: stat.color.withAlpha(30), borderRadius: BorderRadius.circular(10)),
                child: Icon(stat.icon, color: stat.color, size: 20),
              ),
              const SizedBox(height: 12),
              Text(stat.value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: stat.color)),
              const SizedBox(height: 4),
              Text(stat.label, style: const TextStyle(fontSize: 12, color: Color(0xFF888888))),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = <_ActionItem>[
      _ActionItem('Gérer les utilisateurs', Icons.people, '/admin/users'),
      _ActionItem('Valider les vendeurs', Icons.verified, '/vendeur-validation'),
      _ActionItem('Gérer les catégories', Icons.category, '/admin/categories'),
      _ActionItem('Gérer les produits', Icons.inventory, '/admin/products'),
      _ActionItem('Gérer les avis', Icons.star, '/admin/reviews'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Actions rapides', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        ...actions.map((a) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2))]),
          child: ListTile(
            leading: Icon(a.icon, color: AppTheme.primary),
            title: Text(a.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            trailing: const Icon(Icons.chevron_right, color: Color(0xFFAAAAAA)),
            onTap: () => _navigate(context, a.route),
          ),
        )),
      ],
    );
  }

  void _navigate(BuildContext context, String route) {
    context.go(route);
  }
}

class _StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _StatItem(this.label, this.value, this.icon, this.color);
}

class _ActionItem {
  final String label;
  final IconData icon;
  final String route;
  const _ActionItem(this.label, this.icon, this.route);
}