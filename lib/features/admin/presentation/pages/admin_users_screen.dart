import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminUsers());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Utilisateurs', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
      ),
      body: BlocConsumer<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is AdminActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AdminUsersLoaded) {
            final users = state.users;
            if (users.isEmpty) {
              return const Center(child: Text('Aucun utilisateur'));
            }
            return RefreshIndicator(
              onRefresh: () async => context.read<AdminBloc>().add(LoadAdminUsers()),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: users.length,
                itemBuilder: (context, index) => _buildUserCard(users[index]),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
    final isActive = user['est_actif'] as bool? ?? true;
    final role = user['role'] as String? ?? 'CLIENT';
    final vendeurs = user['vendeurs'] as List<dynamic>?;
    final nomBoutique = (vendeurs != null && vendeurs.isNotEmpty) ? vendeurs.first['nom_boutique'] as String? : null;
    final statutValidation = (vendeurs != null && vendeurs.isNotEmpty) ? vendeurs.first['statut_validation'] as String? : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isActive ? AppTheme.primaryContainer : const Color(0xFFEEEEEE),
          child: Text(
            ((user['prenom'] as String? ?? 'U')[0] + (user['nom'] as String? ?? 'S')[0]).toUpperCase(),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isActive ? AppTheme.primary : const Color(0xFF999999)),
          ),
        ),
        title: Text(
          '${user['prenom'] ?? ''} ${user['nom'] ?? ''}'.trim(),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(role, style: TextStyle(fontSize: 11, color: role == 'ADMIN' ? const Color(0xFFE74C3C) : const Color(0xFF888888))),
            if (nomBoutique != null) Text('Boutique: $nomBoutique', style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
            if (statutValidation != null) Text('Validation: $statutValidation', style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
          ],
        ),
        trailing: Switch(
          value: isActive,
          activeThumbColor: AppTheme.primary,
          onChanged: (val) {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text(val ? 'Réactiver ?' : 'Suspendre ?'),
                content: Text(val ? 'Réactiver ce compte ?' : 'Suspendre ce compte ?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      context.read<AdminBloc>().add(SuspendUser(userId: user['id'] as String, suspend: !val));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: val ? AppTheme.primary : AppTheme.error),
                    child: Text(val ? 'Réactiver' : 'Suspendre'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}