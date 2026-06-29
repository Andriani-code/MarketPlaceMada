import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';

class OrdersListScreen extends StatefulWidget {
  const OrdersListScreen({super.key});

  @override
  State<OrdersListScreen> createState() => _OrdersListScreenState();
}

class _OrdersListScreenState extends State<OrdersListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _orders = [
    {
      'id': '#CMD-2024-001',
      'date': '15 Juin 2024',
      'status': 'expédiée',
      'total': 106000,
      'items': 2,
      'vendor': 'Artisan Rova',
      'productImage': 'https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png',
      'semanticLabel': 'Sac en raphia fait main',
    },
    {
      'id': '#CMD-2024-002',
      'date': '12 Juin 2024',
      'status': 'livrée',
      'total': 45000,
      'items': 1,
      'vendor': 'Bois et Traditions',
      'productImage': 'https://img.rocket.new/generatedImages/rocket_gen_img_16415336e-1772237325895.png',
      'semanticLabel': 'Éléphant en bois sculpté',
    },
    {
      'id': '#CMD-2024-003',
      'date': '8 Juin 2024',
      'status': 'confirmée',
      'total': 70000,
      'items': 1,
      'vendor': 'Mode & Confections',
      'productImage': 'https://img.rocket.new/generatedImages/rocket_gen_img_14ccc7b51-1772633809152.png',
      'semanticLabel': 'Robe en wax',
    },
    {
      'id': '#CMD-2024-004',
      'date': '5 Juin 2024',
      'status': 'livrée',
      'total': 35000,
      'items': 1,
      'vendor': 'Déco Malgache',
      'productImage': 'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel': 'Panier mural décoratif',
    },
    {
      'id': '#CMD-2024-005',
      'date': '2 Juin 2024',
      'status': 'en_attente',
      'total': 125000,
      'items': 3,
      'vendor': 'Artisan Rova',
      'productImage': 'https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png',
      'semanticLabel': 'Sac en raphia fait main',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredOrders {
    switch (_tabController.index) {
      case 0: return _orders;
      case 1: return _orders.where((o) => o['status'] == 'en_attente').toList();
      case 2: return _orders.where((o) => o['status'] == 'expédiée').toList();
      case 3: return _orders.where((o) => o['status'] == 'livrée').toList();
      default: return _orders;
    }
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
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildTabBar(),
            Expanded(
              child: _filteredOrders.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) => _buildOrderCard(_filteredOrders[index]),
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

  Widget _buildOrderCard(Map<String, dynamic> order) {
    final status = order['status'] as String;
    final statusData = _getStatusData(status);

    return GestureDetector(
      onTap: () => context.push(AppRoutes.orderDetailScreen, extra: order),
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
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CustomImageWidget(
                imageUrl: order['productImage'] as String,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                semanticLabel: order['semanticLabel'] as String,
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
                        order['id'] as String,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
                      ),
                      const Spacer(),
                      StatusBadgeWidget(
                        label: statusData['label'] as String,
                        type: statusData['type'] as BadgeType,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['vendor'] as String,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        '${order['items']} article(s)',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        order['date'] as String,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_formatPrice(order['total'] as int)} Ar',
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

  Map<String, dynamic> _getStatusData(String status) {
    switch (status) {
      case 'en_attente':
        return {'label': 'En attente', 'type': BadgeType.warning};
      case 'confirmée':
        return {'label': 'Confirmée', 'type': BadgeType.success};
      case 'expédiée':
        return {'label': 'Expédiée', 'type': BadgeType.info};
      case 'livrée':
        return {'label': 'Livrée', 'type': BadgeType.success};
      default:
        return {'label': status, 'type': BadgeType.neutral};
    }
  }
}
