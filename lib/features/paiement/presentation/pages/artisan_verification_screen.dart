import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_bloc.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_event.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_state.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_event.dart';

class ArtisanVerificationScreen extends StatefulWidget {
  const ArtisanVerificationScreen({super.key});

  @override
  State<ArtisanVerificationScreen> createState() =>
      _ArtisanVerificationScreenState();
}

class _ArtisanVerificationScreenState extends State<ArtisanVerificationScreen> {
  @override
  void initState() {
    super.initState();
    _loadPaiements();
  }

  void _loadPaiements() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<PaiementBloc>().add(
            GetPaiementsEnAttente(authState.user.id),
          );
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
      case 'EN_ATTENTE': return 'En attente';
      case 'A_VERIFIER': return 'À vérifier';
      case 'VALIDE': return 'Validé';
      case 'REJETE': return 'Rejeté';
      default: return statut;
    }
  }

  Color _statutColor(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return const Color(0xFFB8860B);
      case 'A_VERIFIER': return const Color(0xFFE65100);
      case 'VALIDE': return AppTheme.primary;
      case 'REJETE': return Colors.red;
      default: return const Color(0xFF888888);
    }
  }

  IconData _statutIcon(String statut) {
    switch (statut) {
      case 'EN_ATTENTE': return Icons.hourglass_empty;
      case 'A_VERIFIER': return Icons.visibility;
      case 'VALIDE': return Icons.check_circle;
      case 'REJETE': return Icons.cancel;
      default: return Icons.help_outline;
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
            Expanded(
              child: BlocListener<PaiementBloc, PaiementState>(
                listenWhen: (prev, curr) => curr is PaiementStatusUpdated,
                listener: (context, state) {
                  if (state is PaiementStatusUpdated) {
                    final paiement = state.paiement;
                    // Note: idCommande est stocké dans le PaiementEntityWithCommande
                    // Pour les mises à jour de statut, l'idCommande était passé dans l'event
                    if (paiement.statut == StatutPaiement.VALIDE) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Paiement validé. Commande confirmée.'),
                          backgroundColor: AppTheme.primary,
                        ),
                      );
                    } else if (paiement.statut == StatutPaiement.REJETE) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Paiement rejeté. Commande annulée.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    _loadPaiements();
                  }
                },
                child: BlocBuilder<PaiementBloc, PaiementState>(
                  builder: (context, state) {
                    if (state is PaiementLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is PaiementsEnAttenteLoaded) {
                      final paiements = state.paiements;
                      if (paiements.isEmpty) {
                        return _buildEmptyState();
                      }
                      return RefreshIndicator(
                        onRefresh: () async => _loadPaiements(),
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          physics: const BouncingScrollPhysics(),
                          itemCount: paiements.length,
                          itemBuilder: (context, index) =>
                              _buildPaiementCard(paiements[index]),
                        ),
                      );
                    }
                    if (state is PaiementError) {
                      return _buildErrorState(state.message);
                    }
                    return _buildEmptyState();
                  },
                ),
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
            child: Text('Vérification des paiements',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF1A1A1A), size: 22),
            onPressed: _loadPaiements,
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
          Icon(Icons.payments, size: 64, color: Color(0xFFCCCCCC)),
          SizedBox(height: 16),
          Text('Aucun paiement en attente',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF888888)),
          ),
          SizedBox(height: 8),
          Text('Les paiements des clients apparaîtront ici.',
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
            Text(message, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadPaiements, child: const Text('Réessayer')),
          ],
        ),
      ),
    );
  }

  Widget _buildPaiementCard(PaiementEntityWithCommande paiementData) {
    final paiement = paiementData.paiement;
    final idCommande = paiementData.idCommande;
    final statutStr = paiement.statut.value;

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
          Row(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: _statutColor(statutStr).withAlpha(25),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(_statutIcon(statutStr), color: _statutColor(statutStr), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Commande #CMD-${idCommande.toString().padLeft(4, '0')}',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${paiement.modePaiement} • ${_formatPrice(paiement.montant)} Ar',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _statutColor(statutStr).withAlpha(20),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _statutColor(statutStr).withAlpha(60)),
                ),
                child: Text(_statutLabel(statutStr),
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _statutColor(statutStr)),
                ),
              ),
            ],
          ),
          if (paiement.statut == StatutPaiement.A_VERIFIER ||
              paiement.statut == StatutPaiement.EN_ATTENTE) ...[
            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFF0F0F0)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showDecisionDialog(paiement, idCommande, true),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: const Text('Rejeter', style: TextStyle(fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _showDecisionDialog(paiement, idCommande, false),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: const Text('Valider', style: TextStyle(fontSize: 13)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _showDecisionDialog(PaiementEntity paiement, int idCommande, bool reject) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          reject ? 'Rejeter le paiement' : 'Valider le paiement',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        content: Text(
          reject
              ? 'Êtes-vous sûr de vouloir rejeter ce paiement ?\nLa commande sera annulée.'
              : 'Confirmez-vous avoir bien reçu le paiement de '
                  '${_formatPrice(paiement.montant)} Ar ?\nLa commande sera marquée comme confirmée.',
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
              context.read<PaiementBloc>().add(
                    UpdateStatutPaiement(
                      idPaiement: paiement.idPaiement,
                      nouveauStatut: reject ? StatutPaiement.REJETE : StatutPaiement.VALIDE,
                      idCommande: idCommande,
                    ),
                  );
              // Mettre à jour le statut de la commande
              context.read<CommandeBloc>().add(
                    UpdateStatutCommande(
                      idCommande,
                      reject ? 'ANNULEE' : 'CONFIRMEE',
                    ),
                  );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: reject ? Colors.red : AppTheme.primary,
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
