import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';

class OrderDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? orderData;

  const OrderDetailScreen({super.key, this.orderData});

  @override
  Widget build(BuildContext context) {
    final order = orderData ?? <String, dynamic>{
      'id': '#CMD-2024-001',
      'date': '15 Juin 2024',
      'status': 'expédiée',
      'total': 106000,
      'items': 2,
      'vendor': 'Artisan Rova',
    };

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context, order),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusCard(order),
                    const SizedBox(height: 20),
                    _buildTrackingSection(order),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Articles commandés'),
                    const SizedBox(height: 12),
                    _buildOrderItems(),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Récapitulatif'),
                    const SizedBox(height: 12),
                    _buildSummaryCard(order),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Adresse de livraison'),
                    const SizedBox(height: 12),
                    _buildAddressCard(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, Map<String, dynamic> order) {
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
              'Commande ${order['id']}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(Map<String, dynamic> order) {
    final status = order['status'] as String;
    final statusLabels = {
      'en_attente': 'En attente de confirmation',
      'confirmée': 'Commande confirmée',
      'expédiée': 'Commande expédiée',
      'livrée': 'Commande livrée',
    };
    final statusLabel = statusLabels[status] ?? status;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, Color(0xFF1A3A1A)],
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
              const Icon(Icons.check_circle, color: Colors.white, size: 28),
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
                      '${order['date']} • ${order['items']} article(s)',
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
                '${_formatPrice(order['total'] as int)} Ar',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingSection(Map<String, dynamic> order) {
    final steps = [
      {'label': 'Commande confirmée', 'date': '${order['date']} - 10:30', 'done': true},
      {'label': 'Préparation en cours', 'date': '${order['date']} - 14:15', 'done': true},
      {'label': 'Expédiée', 'date': '${order['date']} - 16:45', 'done': order['status'] != 'en_attente'},
      {'label': 'Livrée', 'date': 'Prévue le 20 Juin', 'done': order['status'] == 'livrée'},
    ];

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

  Widget _buildOrderItems() {
    final items = [
      {'name': 'Sac en raphia fait main', 'qty': 1, 'price': 60000},
      {'name': 'Panier mural décoratif', 'qty': 1, 'price': 35000},
      {'name': 'Frais de livraison', 'qty': 1, 'price': 11000},
    ];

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
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isLast = index == items.length - 1;
          return Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item['name'] as String,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)),
                    ),
                  ),
                  Text(
                    'x${item['qty']}',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 90,
                    child: Text(
                      '${_formatPrice(item['price'] as int)} Ar',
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
      ),
    );
  }

  Widget _buildSummaryCard(Map<String, dynamic> order) {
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
          _summaryRow('Sous-total', '${_formatPrice((order['total'] as int) - 11000)} Ar'),
          const SizedBox(height: 8),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 8),
          _summaryRow('Livraison', '11 000 Ar'),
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
                '${_formatPrice(order['total'] as int)} Ar',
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

  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.location_on, color: AppTheme.primary, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adresse principale',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
                ),
                SizedBox(height: 4),
                Text(
                  'Lot II K 15 Andohatapenaka\nAntananarivo 101\nMadagascar',
                  style: TextStyle(fontSize: 12, color: Color(0xFF666666), height: 1.5),
                ),
                SizedBox(height: 2),
                Text(
                  '+261 34 12 345 67',
                  style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
}
