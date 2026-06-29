import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_state.dart';
import '../widgets/cart_app_bar_widget.dart';
import '../widgets/cart_item_list_widget.dart';
import '../widgets/cart_recommendations_widget.dart';
import '../widgets/cart_summary_widget.dart';
import '../widgets/cart_trust_banner_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const int _deliveryFee = 10000;
  Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _loadPanier();
  }

  void _loadPanier() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<PanierBloc>().add(LoadPanier(authState.user.id));
    }
  }

  String? _getIdClient() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) return authState.user.id;
    return null;
  }

  void _updateQuantite(PanierEntity item, int delta) {
    final idClient = _getIdClient();
    if (idClient == null) return;
    final newQty = item.quantite + delta;
    if (newQty <= 0) {
      context.read<PanierBloc>().add(RemoveFromPanier(
        idClient: idClient,
        idProduit: item.idProduit,
      ));
    } else {
      context.read<PanierBloc>().add(UpdateQuantite(
        idClient: idClient,
        idProduit: item.idProduit,
        quantite: newQty,
      ));
    }
  }

  void _removeItem(PanierEntity item) {
    final idClient = _getIdClient();
    if (idClient == null) return;
    context.read<PanierBloc>().add(RemoveFromPanier(
      idClient: idClient,
      idProduit: item.idProduit,
    ));
  }

  void _toggleItem(PanierEntity item, bool value) {
    setState(() {
      if (value) {
        _selectedIds.add(item.idProduit);
      } else {
        _selectedIds.remove(item.idProduit);
      }
    });
  }

  void _toggleAll(List<PanierEntity> items, bool value) {
    setState(() {
      if (value) {
        _selectedIds = items.map((e) => e.idProduit).toSet();
      } else {
        _selectedIds.clear();
      }
    });
  }

  void _clearCart() {
    final idClient = _getIdClient();
    if (idClient == null) return;
    context.read<PanierBloc>().add(ClearPanier(idClient));
    setState(() => _selectedIds.clear());
  }

  bool get _allSelected => _selectedIds.isNotEmpty;
  int get _selectedCount => _selectedIds.length;

  int _calcSubtotal(List<PanierEntity> items) {
    return items
        .where((item) => _selectedIds.contains(item.idProduit))
        .fold<int>(
          0,
          (sum, item) => sum + (item.prixProduit?.toInt() ?? 0) * item.quantite,
        );
  }

  void _onNavTap(int index) {
    if (index == 0) {
      context.go(AppRoutes.homeScreen);
    } else if (index == 4) {
      context.push(AppRoutes.profileScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PanierBloc, PanierState>(
      builder: (context, state) {
        final panier = state is PanierLoaded ? state.panier : <PanierEntity>[];
        final isLoading = state is PanierLoading;
        final errorMsg = state is PanierError ? state.message : null;

        // Sync selected IDs when data loads
        if (state is PanierLoaded && panier.isNotEmpty && _selectedIds.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _selectedIds = panier.map((e) => e.idProduit).toSet());
          });
        }

        return Scaffold(
          backgroundColor: AppTheme.backgroundLight,
          body: SafeArea(
            child: Column(
              children: [
                CartAppBarWidget(
                  itemCount: panier.length,
                  onNotificationTap: () => context.push(AppRoutes.notificationsScreen),
                ),
                Expanded(
                  child: isLoading && panier.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : errorMsg != null && panier.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomIconWidget(
                                      iconName: 'error_outline',
                                      color: const Color(0xFFCCCCCC),
                                      size: 48,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      errorMsg,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF888888),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    ElevatedButton(
                                      onPressed: _loadPanier,
                                      child: const Text('Réessayer'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 12),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    child: CartTrustBannerWidget(),
                                  ),
                                  const SizedBox(height: 16),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text(
                                      'Articles dans votre panier (${panier.length})',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  CartItemListWidget(
                                    panierItems: panier,
                                    selectedIds: _selectedIds,
                                    onQuantityChange: _updateQuantite,
                                    onRemove: _removeItem,
                                    onToggle: _toggleItem,
                                  ),
                                  const SizedBox(height: 8),
                                  if (panier.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: () => _toggleAll(panier, !_allSelected),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  decoration: BoxDecoration(
                                                    color: _allSelected
                                                        ? AppTheme.primary
                                                        : Colors.white,
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                      color: _allSelected
                                                          ? AppTheme.primary
                                                          : const Color(0xFFCCCCCC),
                                                      width: 2,
                                                    ),
                                                  ),
                                                  child: _allSelected
                                                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                                                      : null,
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Tout sélectionner',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppTheme.primary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: _clearCart,
                                            child: Row(
                                              children: [
                                                CustomIconWidget(
                                                  iconName: 'delete',
                                                  color: AppTheme.error,
                                                  size: 16,
                                                ),
                                                const SizedBox(width: 4),
                                                const Text(
                                                  'Vider le panier',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppTheme.error,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  const SizedBox(height: 16),
                                  if (panier.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16),
                                      child: CartSummaryWidget(
                                        subtotal: _calcSubtotal(panier),
                                        deliveryFee: _deliveryFee,
                                        selectedCount: _selectedCount,
                                        onCheckout: () {
                                  final selectedItems = panier
                                      .where((e) => _selectedIds.contains(e.idProduit))
                                      .toList();
                                  context.push(AppRoutes.checkoutScreen, extra: selectedItems);
                                },
                                      ),
                                    ),
                                  const SizedBox(height: 24),
                                  const CartRecommendationsWidget(),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: AppNavigation(
            currentIndex: 3,
            onTap: _onNavTap,
            cartCount: panier.length,
          ),
        );
      },
    );
  }
}
