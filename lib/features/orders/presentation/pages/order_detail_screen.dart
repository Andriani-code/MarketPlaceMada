import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_state.dart';

class OrderDetailScreen extends StatelessWidget {
  final CommandeEntity? commandeData;

  const OrderDetailScreen({super.key, this.commandeData});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommandeBloc, CommandeState>(
      builder: (context, state) {
        CommandeEntity? commande = commandeData;

        // If we just updated the status, use the updated version
        if (state is CommandeStatusUpdated && commande != null) {
          commande = state.commande;
        }

        if (commande == null) {
          return Scaffold(
            backgroundColor: AppTheme.backgroundLight,
            body: SafeArea(
              child: Column(
                children: [
                  _buildAppBar(context, null),
                  const Expanded(
                    child: Center(
                      child: Text('Commande introuvable'),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final statutLabels = {
          'EN_ATTENTE': 'En attente de paiement',
          'A_VERIFIER': 'Paiement à vérifier',
          'CONFIRMEE': 'Commande confirmée',
          'EXPEDIEE': 'Commande expédiée',
          'LIVREE': 'Commande livrée',
          'ANNULEE': 'Commande annulée',
        };
        final statusLabel = statutLabels[commande.statut] ?? commande.statut;

        final formattedDate =
            '${commande.dateCommande.day}/${commande.dateCommande.month}/${commande.dateCommande.year}';

        final steps = _buildTrackingSteps(commande);

        return Scaffold(
          backgroundColor: AppTheme.backgroundLight,
          body: SafeArea(
            child: Column(
              children: [
                _buildAppBar(context, commande),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatusCard(commande, statusLabel, formattedDate),
                        const SizedBox(height: 20),
                        _buildTrackingSection(steps),
                        const SizedBox(height: 20),
                        _buildSectionTitle('Récapitulatif'),
                        const SizedBox(height: 12),
                        _buildSummaryCard(commande),
                        const SizedBox(height: 20),
                        _buildSectionTitle('Adresse de livraison'),
                        const SizedBox(height: 12),
                        _buildAddressCard(commande),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> _buildTrackingSteps(CommandeEntity commande) {
    final dateStr =
        '${commande.dateCommande.day}/${commande.dateCommande.month}/${commande.dateCommande.year}';

    return [
      {'label': 'Commande créée', 'date': dateStr, 'done': true},
      {
        'label': 'Paiement effectué',
        'date': commande.statut != 'EN_ATTENTE' ? dateStr : 'En attente',
        'done': commande.statut != 'EN_ATTENTE' && commande.statut != 'A_VERIFIER',
      },
      {
        'label': 'Commande confirmée',
        'date': (commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE') ? dateStr : 'En attente',
        'done': commande.statut == 'EXPEDIEE' || commande.statut == 'LIVREE',
      },
      {
        'label': 'Livrée',
        'date': commande.statut == 'LIVREE' ? dateStr : 'En attente',
        'done': commande.statut == 'LIVREE',
      },
    ];
  }

  Widget _buildAppBar(BuildContext context, CommandeEntity? commande) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.pop(),
          ),
          Expanded(
            child: Text(
              commande != null
                  ? 'Commande #CMD-${commande.idCommande.toString().padLeft(4, '0')}'
                  : 'Détail commande',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(CommandeEntity commande, String statusLabel, String dateFormatted) {
    final isAnnulee = commande.statut == 'ANNULEE';
    final bgColors = isAnnulee
        ? [Colors.red.shade700, Colors.red.shade900]
        : [AppTheme.primary, const Color(0xFF1A3A1A)];
    final icon = isAnnulee ? Icons.cancel : Icons.check_circle;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: bgColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      statusLabel,
                      style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dateFormatted,
                      style: const TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 13, color: Colors.white70)),
              Text(
                '${_formatPrice(commande.montantTotal)} Ar',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingSection(List<Map<String, dynamic>> steps) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Suivi de commande'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 8, offset: const Offset(0, 2)),
            ],
          ),
          child: Column(
            children: List.generate(steps.length, (index) {
              final step = steps[index];
              final isDone = step['done'] as bool;
              final isLast = index == steps.length - 1;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isDone ? AppTheme.primary : const Color(0xFFE0E0E0),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(Icons.check, size: 14, color: Colors.white)
                              : const Icon(Icons.more_horiz, size: 14, color: Color(0xFF999999)),
                        ),
                      ),
                      if (!isLast)
                        Container(
                          width: 2,
                          height: 30,
                          color: isDone ? AppTheme.primary : const Color(0xFFE0E0E0),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step['label'] as String,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isDone ? FontWeight.w700 : FontWeight.w600,
                              color: isDone ? const Color(0xFF1A1A1A) : const Color(0xFF999999),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            step['date'] as String,
                            style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
    );
  }

  Widget _buildSummaryCard(CommandeEntity commande) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          _summaryRow('Montant total', '${_formatPrice(commande.montantTotal)} Ar'),
          const SizedBox(height: 8),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
              ),
              Text(
                '${_formatPrice(commande.montantTotal)} Ar',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF666666))),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
      ],
    );
  }

  Widget _buildAddressCard(CommandeEntity commande) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.location_on, color: AppTheme.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Adresse de livraison',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
                ),
                const SizedBox(height: 4),
                Text(
                  commande.adresseLivraison,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF666666), height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
}
