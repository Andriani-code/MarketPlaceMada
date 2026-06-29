import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_event.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_state.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_bloc.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_event.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_state.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPaymentIndex = 0;
  static const int _deliveryFee = 10000;

  final List<Map<String, dynamic>> _paymentMethods = [
    {'name': 'Mobile Money (MVola)', 'icon': Icons.phone_android, 'color': 0xFFE91E63, 'mode': 'MVOLA'},
    {'name': 'Orange Money', 'icon': Icons.phone_iphone, 'color': 0xFFFF6D00, 'mode': 'ORANGE_MONEY'},
    {'name': 'Carte bancaire (Visa/MC)', 'icon': Icons.credit_card, 'color': 0xFF1976D2, 'mode': 'CARTE'},
    {'name': 'Paiement à la livraison', 'icon': Icons.delivery_dining, 'color': 0xFF2A5F2A, 'mode': 'LIVRAISON'},
  ];

  List<PanierEntity> _getCartItems() {
    final extra = GoRouterState.of(context).extra;
    if (extra is List<PanierEntity>) return extra;
    return [];
  }

  int _calcSubtotal(List<PanierEntity> items) {
    return items.fold<int>(
      0,
      (sum, item) => sum + (item.prixProduit?.toInt() ?? 0) * item.quantite,
    );
  }

  int get _total => _calcSubtotal(_getCartItems()) + _deliveryFee;

  void _confirmOrder() {
    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    final items = _getCartItems();
    final modePaiement = _paymentMethods[_selectedPaymentIndex]['mode'] as String;

    // Pour Mobile Money : d'abord créer le paiement, puis la commande avec id_paiement
    if (modePaiement == 'MVOLA' || modePaiement == 'ORANGE_MONEY') {
      context.read<PaiementBloc>().add(
            ResetPaiement(),
          );
      context.read<CommandeBloc>().add(
            ResetCommande(),
          );
      // Créer d'abord le paiement
      context.read<PaiementBloc>().add(
            CreatePaiement(
              montant: _total.toDouble(),
              modePaiement: modePaiement,
            ),
          );
    } else {
      // Paiement non Mobile Money : créer commande sans paiement
      context.read<CommandeBloc>().add(
            CreateCommande(
              idClient: authState.user.id,
              idArtisan: _idVendeur.isNotEmpty ? _idVendeur : null,
              montantTotal: _total.toDouble(),
              adresseLivraison: 'Adresse principale – Lot II K 15 Andohatapenaka, Antananarivo 101',
              articles: items
                  .map((e) => {
                        'idProduit': e.idProduit,
                        'quantite': e.quantite,
                        'prix': e.prixProduit ?? 0,
                      })
                  .toList(),
            ),
          );

      context.read<PanierBloc>().add(ClearPanier(authState.user.id));
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Commande confirmée !', style: TextStyle(fontWeight: FontWeight.w800)),
          content: const Text(
            'Votre commande a été transmise au vendeur. Vous recevrez une notification dès qu\'elle sera expédiée.',
            style: TextStyle(fontSize: 14),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  String get _idVendeur {
    final items = _getCartItems();
    if (items.isEmpty) return '';
    // Tous les articles devraient avoir le même vendeur dans un panier
    return items.first.idVendeur ?? '';
  }

  String _formatPrice(int price) {
    if (price >= 1000) {
      final thousands = price ~/ 1000;
      final remainder = price % 1000;
      if (remainder == 0) return '$thousands 000';
      return '$thousands ${remainder.toString().padLeft(3, '0')}';
    }
    return '$price';
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = _getCartItems();
    final subtotal = _calcSubtotal(cartItems);

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: MultiBlocListener(
        listeners: [
          BlocListener<CommandeBloc, CommandeState>(
            listener: (context, state) {
              if (state is CommandeError && !state.message.contains('paiement')) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
          ),
          BlocListener<PaiementBloc, PaiementState>(
            listener: (context, state) {
              if (state is PaiementCreated) {
                final authState = context.read<AuthBloc>().state;
                if (authState is! AuthAuthenticated) return;
                final items = _getCartItems();

                // Paiement créé → maintenant créer la commande avec idPaiement et idArtisan
                context.read<CommandeBloc>().add(
                      CreateCommande(
                        idClient: authState.user.id,
                        idArtisan: _idVendeur.isNotEmpty ? _idVendeur : null,
                        montantTotal: _total.toDouble(),
                        adresseLivraison: 'Adresse principale – Lot II K 15 Andohatapenaka, Antananarivo 101',
                        articles: items
                            .map((e) => {
                                  'idProduit': e.idProduit,
                                  'quantite': e.quantite,
                                  'prix': e.prixProduit ?? 0,
                                })
                            .toList(),
                        idPaiement: state.paiement.idPaiement,
                      ),
                    );
              }
            },
          ),
          BlocListener<CommandeBloc, CommandeState>(
            listenWhen: (prev, curr) => curr is CommandeCreated,
            listener: (context, state) {
              if (state is CommandeCreated) {
                final authState = context.read<AuthBloc>().state;

                // Commande créée → naviguer vers le flow de paiement
                context.push(
                  AppRoutes.paiementFlow,
                  extra: {
                    'idCommande': state.commande.idCommande,
                    'idPaiement': state.commande.idPaiement,
                    'montant': _total.toDouble(),
                    'modePaiement':
                        _paymentMethods[_selectedPaymentIndex]['mode'] as String,
                    'idVendeur': _idVendeur,
                  },
                );

                // Clear panier après redirection
                if (authState is AuthAuthenticated) {
                  context.read<PanierBloc>().add(
                        ClearPanier(authState.user.id),
                      );
                }
              }
            },
          ),
        ],
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Adresse de livraison'),
                      const SizedBox(height: 12),
                      _buildAddressSelector(),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Mode de paiement'),
                      const SizedBox(height: 12),
                      ...List.generate(
                        _paymentMethods.length,
                        (index) => _buildPaymentOption(index),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Récapitulatif de la commande'),
                      const SizedBox(height: 12),
                      _buildOrderSummary(cartItems, subtotal),
                      const SizedBox(height: 24),
                      _buildTrustBanner(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              _buildBottomBar(),
            ],
          ),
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
              'Finaliser la commande',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
    );
  }

  Widget _buildAddressSelector() {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (ctx) => Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Adresse de livraison',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.location_on, color: AppTheme.primary),
                  title: const Text('Adresse principale',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  subtitle: const Text('Lot II K 15 Andohatapenaka\nAntananarivo 101',
                      style: TextStyle(fontSize: 12)),
                  trailing: const Icon(Icons.check_circle, color: AppTheme.primary),
                  onTap: () => Navigator.pop(ctx),
                ),
              ],
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Icon(Icons.location_on, color: AppTheme.primary, size: 20)),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Adresse principale',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A))),
                  SizedBox(height: 2),
                  Text(
                    'Lot II K 15 Andohatapenaka, Antananarivo 101',
                    style: TextStyle(fontSize: 11, color: Color(0xFF888888)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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

  Widget _buildPaymentOption(int index) {
    final method = _paymentMethods[index];
    final isSelected = _selectedPaymentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentIndex = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppTheme.primary : const Color(0xFFEEEEEE),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(method['color'] as int).withAlpha(25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  method['icon'] as IconData,
                  color: Color(method['color'] as int),
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                method['name'] as String,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppTheme.primary : const Color(0xFFCCCCCC),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(Icons.check_circle, color: AppTheme.primary, size: 22),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(List<PanierEntity> cartItems, int subtotal) {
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
          ...List.generate(cartItems.length, (index) {
            final item = cartItems[index];
            final isLast = index == cartItems.length - 1;
            final itemTotal = (item.prixProduit?.toInt() ?? 0) * item.quantite;
            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.nomProduit ?? 'Produit',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)),
                      ),
                    ),
                    Text('x${item.quantite}', style: const TextStyle(fontSize: 12, color: Color(0xFF888888))),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 90,
                      child: Text(
                        '${_formatPrice(itemTotal)} Ar',
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
                      ),
                    ),
                  ],
                ),
                if (!isLast) const SizedBox(height: 10),
                if (!isLast) const Divider(height: 1, color: Color(0xFFF0F0F0)),
                if (!isLast) const SizedBox(height: 10),
              ],
            );
          }),
          const SizedBox(height: 8),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 8),
          _summaryRow('Sous-total', '${_formatPrice(subtotal)} Ar'),
          const SizedBox(height: 8),
          _summaryRow('Livraison', '${_formatPrice(_deliveryFee)} Ar'),
          const SizedBox(height: 8),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
              Text(
                '${_formatPrice(_total)} Ar',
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

  Widget _buildTrustBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_user, color: AppTheme.primary, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Paiement sécurisé • Vos informations sont protégées par un chiffrement de bout en bout.',
              style: TextStyle(fontSize: 11, color: Color(0xFF2A5F2A), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Total à payer', style: TextStyle(fontSize: 11, color: Color(0xFF888888))),
                  const SizedBox(height: 2),
                  Text(
                    '${_formatPrice(_total)} Ar',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.primary),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: _confirmOrder,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Confirmer la commande', style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
