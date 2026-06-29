import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_state.dart';
import 'package:marketplacemada/features/admin/domain/entities/vendeur_en_attente.dart';
import 'package:marketplacemada/shared/widgets/status_badge_widget.dart';

class VendeurValidationScreen extends StatefulWidget {
  const VendeurValidationScreen({super.key});

  @override
  State<VendeurValidationScreen> createState() => _VendeurValidationScreenState();
}

class _VendeurValidationScreenState extends State<VendeurValidationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<VendeurAdminBloc>().add(const LoadVendeursEnAttente());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: BlocConsumer<VendeurAdminBloc, VendeurAdminState>(
                listener: (context, state) {
                  if (state is VendeurAdminActionSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: AppTheme.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                  } else if (state is VendeurAdminError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: AppTheme.error,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is VendeurAdminLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is VendeursLoaded) {
                    if (state.vendeurs.isEmpty) {
                      return _buildEmptyState();
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<VendeurAdminBloc>().add(const LoadVendeursEnAttente());
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.vendeurs.length,
                        itemBuilder: (context, index) =>
                            _buildVendeurCard(state.vendeurs[index]),
                      ),
                    );
                  }
                  if (state is VendeurAdminError) {
                    return _buildErrorState(state.message);
                  }
                  return _buildEmptyState();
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
              'Validation des artisans',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.read<VendeurAdminBloc>().add(const LoadVendeursEnAttente()),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.storefront_outlined, size: 64, color: Color(0xFFCCCCCC)),
          SizedBox(height: 16),
          Text(
            'Aucune inscription en attente',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF888888)),
          ),
          SizedBox(height: 8),
          Text(
            'Les demandes d\'inscription apparaîtront ici.',
            style: TextStyle(fontSize: 13, color: Color(0xFFAAAAAA)),
            textAlign: TextAlign.center,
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
            const Icon(Icons.error_outline, size: 48, color: AppTheme.error),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<VendeurAdminBloc>().add(const LoadVendeursEnAttente()),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVendeurCard(VendeurEnAttente vendeur) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête : icône + infos
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.accentLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.storefront_outlined, color: AppTheme.accent, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendeur.nomBoutique,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      vendeur.fullName,
                      style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
                    ),
                  ],
                ),
              ),
              StatusBadgeWidget(
                label: 'En attente',
                type: BadgeType.warning,
              ),
            ],
          ),

          // Description
          if (vendeur.description != null && vendeur.description!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              vendeur.description!,
              style: const TextStyle(fontSize: 13, color: Color(0xFF666666), height: 1.4),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],

          // Infos supplémentaires
          const SizedBox(height: 12),
          _buildInfoRow(Icons.person_outline, 'Propriétaire', vendeur.fullName),
          if (vendeur.telephone != null)
            _buildInfoRow(Icons.phone_outlined, 'Téléphone', vendeur.telephone!),
          if (vendeur.operateurMobile != null)
            _buildInfoRow(Icons.phone_android, 'Mobile Money', '${vendeur.operateurMobile} ${vendeur.numeroMobile ?? ''}'),
          if (vendeur.dateInscription != null)
            _buildInfoRow(Icons.calendar_today_outlined, 'Inscrit le', _formatDate(vendeur.dateInscription!)),

          // Boutons d'action
          const SizedBox(height: 14),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showDecisionDialog(vendeur, true),
                  icon: const Icon(Icons.close, size: 18),
                  label: const Text('Rejeter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.error,
                    side: const BorderSide(color: AppTheme.error),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _showDecisionDialog(vendeur, false),
                  icon: const Icon(Icons.check, size: 18),
                  label: const Text('Valider'),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF999999)),
          const SizedBox(width: 8),
          Text(
            '$label : ',
            style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF444444)),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  void _showDecisionDialog(VendeurEnAttente vendeur, bool reject) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(
              reject ? Icons.block : Icons.check_circle,
              color: reject ? AppTheme.error : AppTheme.primary,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              reject ? 'Rejeter l\'inscription' : 'Valider l\'inscription',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
          ],
        ),
        content: Text(
          reject
              ? 'Êtes-vous sûr de vouloir rejeter la boutique "${vendeur.nomBoutique}" ?\n\n'
                  'Le vendeur ${vendeur.fullName} sera notifié du refus.'
              : 'Valider la boutique "${vendeur.nomBoutique}" ?\n\n'
                  'Le vendeur ${vendeur.fullName} pourra commencer à vendre.',
          style: const TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              if (reject) {
                context.read<VendeurAdminBloc>().add(RejeterVendeur(vendeur.id));
              } else {
                context.read<VendeurAdminBloc>().add(ValiderVendeur(vendeur.id));
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: reject ? AppTheme.error : AppTheme.primary,
            ),
            child: Text(
              reject ? 'Rejeter' : 'Valider',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
