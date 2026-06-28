
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'type': 'order',
      'title': 'Commande expédiée !',
      'message':
          'Votre commande #CMD-2024-001 a été expédiée. Livraison prévue dans 2-3 jours.',
      'time': 'Il y a 2h',
      'isRead': false,
      'iconName': 'local_shipping',
      'iconColor': 0xFF2A5F2A,
      'iconBg': 0xFFE8F5E8,
    },
    {
      'type': 'promo',
      'title': 'Offre spéciale – 20% de réduction',
      'message':
          'Profitez de 20% de réduction sur toute la catégorie Artisanat ce week-end !',
      'time': 'Il y a 5h',
      'isRead': false,
      'iconName': 'local_offer',
      'iconColor': 0xFFF5A623,
      'iconBg': 0xFFFFF3E0,
    },
    {
      'type': 'favorite',
      'title': 'Produit favori de retour en stock',
      'message':
          'Le "Sac en raphia fait main" de Artisan Rova est de nouveau disponible.',
      'time': 'Il y a 1j',
      'isRead': true,
      'iconName': 'favorite',
      'iconColor': 0xFFE53935,
      'iconBg': 0xFFFFEBEE,
    },
    {
      'type': 'order',
      'title': 'Commande livrée',
      'message':
          'Votre commande #CMD-2024-002 a été livrée avec succès. Donnez votre avis !',
      'time': 'Il y a 2j',
      'isRead': true,
      'iconName': 'check_circle',
      'iconColor': 0xFF2A5F2A,
      'iconBg': 0xFFE8F5E8,
    },
    {
      'type': 'vendor',
      'title': 'Nouveau produit de Bois et Traditions',
      'message':
          'Bois et Traditions a ajouté 5 nouveaux produits à sa boutique.',
      'time': 'Il y a 3j',
      'isRead': true,
      'iconName': 'storefront',
      'iconColor': 0xFF8D6E63,
      'iconBg': 0xFFEFEBE9,
    },
    {
      'type': 'promo',
      'title': 'Vente flash – 24h seulement',
      'message':
          'Jusqu\'à 40% de réduction sur une sélection de bijoux et montres.',
      'time': 'Il y a 4j',
      'isRead': true,
      'iconName': 'flash_on',
      'iconColor': 0xFFF5A623,
      'iconBg': 0xFFFFF3E0,
    },
    {
      'type': 'order',
      'title': 'Commande confirmée',
      'message': 'Votre commande #CMD-2024-003 a été confirmée par le vendeur.',
      'time': 'Il y a 5j',
      'isRead': true,
      'iconName': 'receipt_long',
      'iconColor': 0xFF2A5F2A,
      'iconBg': 0xFFE8F5E8,
    },
  ];

  int get _unreadCount =>
      _notifications.where((n) => !(n['isRead'] as bool)).length;

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n['isRead'] = true;
      }
    });
  }

  void _markRead(int index) {
    setState(() {
      _notifications[index]['isRead'] = true;
    });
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
              child: _notifications.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _notifications.length,
                      itemBuilder: (context, index) {
                        return _NotificationItem(
                          notification: _notifications[index],
                          onTap: () => _markRead(index),
                        );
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
            icon: const Icon(
              Icons.arrow_back,
              color: Color(0xFF1A1A1A),
              size: 22,
            ),
            onPressed: () => context.pop(),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    if (_unreadCount > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.error,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$_unreadCount',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          if (_unreadCount > 0)
            GestureDetector(
              onTap: _markAllRead,
              child: const Text(
                'Tout lire',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                ),
              ),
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
          Icon(Icons.notifications_none, size: 64, color: Color(0xFFCCCCCC)),
          SizedBox(height: 16),
          Text(
            'Aucune notification',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF888888),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Vous serez notifié des offres et\nmises à jour de vos commandes.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final Map<String, dynamic> notification;
  final VoidCallback onTap;

  const _NotificationItem({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isRead = notification['isRead'] as bool;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : AppTheme.primaryContainer,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isRead
                ? const Color(0xFFEEEEEE)
                : AppTheme.primary.withAlpha(40),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(notification['iconBg'] as int),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: notification['iconName'] as String,
                  color: Color(notification['iconColor'] as int),
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification['title'] as String,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isRead
                                ? FontWeight.w600
                                : FontWeight.w800,
                            color: const Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification['message'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF666666),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notification['time'] as String,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
