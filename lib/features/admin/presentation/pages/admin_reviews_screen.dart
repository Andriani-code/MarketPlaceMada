import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminReviewsScreen extends StatefulWidget {
  const AdminReviewsScreen({super.key});

  @override
  State<AdminReviewsScreen> createState() => _AdminReviewsScreenState();
}

class _AdminReviewsScreenState extends State<AdminReviewsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminReviews());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Avis', style: TextStyle(fontWeight: FontWeight.w800)),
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
          if (state is AdminReviewsLoaded) {
            final reviews = state.reviews;
            if (reviews.isEmpty) {
              return const Center(child: Text('Aucun avis'));
            }
            return RefreshIndicator(
              onRefresh: () async => context.read<AdminBloc>().add(LoadAdminReviews()),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: reviews.length,
                itemBuilder: (context, index) => _buildReviewCard(reviews[index]),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    final note = review['note'] as int? ?? 0;
    final utilisateur = review['utilisateurs'] as Map?;
    final produit = review['produits'] as Map?;
    final nomClient = utilisateur != null ? '${utilisateur['prenom'] ?? ''} ${utilisateur['nom'] ?? ''}'.trim() : 'Anonyme';
    final nomProduit = produit != null ? produit['nom'] as String? : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTheme.primaryContainer,
                  child: Text(nomClient.isNotEmpty ? nomClient[0].toUpperCase() : '?',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(nomClient, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20, color: AppTheme.error),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Supprimer ?'),
                        content: const Text('Supprimer cet avis définitivement ?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(ctx);
                              context.read<AdminBloc>().add(DeleteAdminReview(review['id_avis'] as int));
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
                            child: const Text('Supprimer'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: List.generate(5, (i) => Icon(
                i < note ? Icons.star : Icons.star_border,
                size: 16, color: i < note ? AppTheme.accent : const Color(0xFFDDDDDD),
              )),
            ),
            if (review['commentaire'] != null && (review['commentaire'] as String).isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(review['commentaire'] as String, style: const TextStyle(fontSize: 13, color: Color(0xFF444444), height: 1.4)),
            ],
            if (nomProduit != null) ...[
              const SizedBox(height: 6),
              Text('Produit: $nomProduit', style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA))),
            ],
            if (review['date_avis'] != null) ...[
              const SizedBox(height: 2),
              Text('${review['date_avis']}', style: const TextStyle(fontSize: 11, color: Color(0xFFBBBBBB))),
            ],
          ],
        ),
      ),
    );
  }
}