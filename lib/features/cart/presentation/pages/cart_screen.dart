import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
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
  // TODO: Replace with Riverpod/Bloc for production

  final List<Map<String, dynamic>> _cartItemMaps = [
    {
      'id': '1',
      'name': 'Sac en raphia fait main',
      'category': 'Artisanat',
      'price': 60000,
      'quantity': 1,
      'isSelected': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png',
      'semanticLabel':
          'Handwoven natural raphia tote bag with leather handles on beige background',
    },
    {
      'id': '2',
      'name': 'Éléphant en bois sculpté',
      'category': 'Maison & Décoration',
      'price': 45000,
      'quantity': 1,
      'isSelected': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1722532476187-70120c1dca4c',
      'semanticLabel':
          'Dark rosewood hand-carved elephant sculpture in walking pose on white background',
    },
    {
      'id': '3',
      'name': 'Robe en wax',
      'category': 'Mode & Accessoires',
      'price': 70000,
      'quantity': 1,
      'isSelected': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13b6e2cb6-1765354968164.png',
      'semanticLabel':
          'Vibrant red green yellow traditional wax print African dress with flowing skirt',
    },
  ];

  late List<Map<String, dynamic>> _cartItems;
  static const int _deliveryFee = 10000;

  @override
  void initState() {
    super.initState();
    _cartItems = List<Map<String, dynamic>>.from(_cartItemMaps);
  }

  void _updateQuantity(int index, int delta) {
    setState(() {
      final newQty = (_cartItems[index]['quantity'] as int) + delta;
      if (newQty > 0) {
        _cartItems[index] = {..._cartItems[index], 'quantity': newQty};
      }
    });
  }

  void _removeItem(int index) {
    setState(() => _cartItems.removeAt(index));
  }

  void _toggleItem(int index, bool value) {
    setState(() {
      _cartItems[index] = {..._cartItems[index], 'isSelected': value};
    });
  }

  void _toggleAll(bool value) {
    setState(() {
      _cartItems = _cartItems
          .map((item) => {...item, 'isSelected': value})
          .toList();
    });
  }

  void _clearCart() {
    setState(() => _cartItems.clear());
  }

  int get _subtotal => _cartItems
      .where((item) => item['isSelected'] as bool)
      .fold(
        0,
        (sum, item) => sum + (item['price'] as int) * (item['quantity'] as int),
      );

  bool get _allSelected =>
      _cartItems.isNotEmpty &&
      _cartItems.every((item) => item['isSelected'] as bool);

  int get _selectedCount =>
      _cartItems.where((item) => item['isSelected'] as bool).length;

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.homeScreen,
        (r) => false,
      );
    } else if (index == 4) {
      context.pushNamed(AppRoutes.homeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            CartAppBarWidget(itemCount: _cartItems.length),
            Expanded(
              child: SingleChildScrollView(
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
                        'Articles dans votre panier (${_cartItems.length})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    CartItemListWidget(
                      cartItems: _cartItems,
                      onQuantityChange: _updateQuantity,
                      onRemove: _removeItem,
                      onToggle: _toggleItem,
                    ),
                    const SizedBox(height: 8),
                    if (_cartItems.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => _toggleAll(!_allSelected),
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
                                        ? const Icon(
                                            Icons.check,
                                            size: 14,
                                            color: Colors.white,
                                          )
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
                    if (_cartItems.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: CartSummaryWidget(
                          subtotal: _subtotal,
                          deliveryFee: _deliveryFee,
                          selectedCount: _selectedCount,
                          onCheckout: () {},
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
        cartCount: _cartItems.length,
      ),
    );
  }
}
