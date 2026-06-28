import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';

import 'package:marketplacemada/app/router/app_router.dart';
import '../widgets/profile_addresses_widget.dart';
import '../widgets/profile_app_bar_widget.dart';
import '../widgets/profile_favorites_widget.dart';
import '../widgets/profile_orders_widget.dart';
import '../widgets/profile_settings_widget.dart';
import '../widgets/profile_user_card_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // TODO: Replace with Riverpod/Bloc for production

  final Map<String, dynamic> _userMap = {
    'name': 'Rakoto Andrianina',
    'email': 'rakoto.andrianina@gmail.com',
    'phone': '+261 34 12 345 67',
    'avatarUrl': '',
    'semanticLabel': 'Profile avatar placeholder for Rakoto Andrianina',
  };

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.homeScreen,
        (r) => false,
      );
    } else if (index == 3) {
      context.pushNamed(AppRoutes.homeScreen);
    }
  }

  void _onLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Se déconnecter',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: const Text(
          'Voulez-vous vraiment vous déconnecter de MarketplaceMada ?',
          style: TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Annuler',
              style: TextStyle(color: Color(0xFF888888)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.homeScreen,
                (r) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Se déconnecter'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            ProfileAppBarWidget(userName: _userMap['name'] as String),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ProfileUserCardWidget(user: _userMap),
                    ),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ProfileOrdersWidget(),
                    ),
                    const SizedBox(height: 20),
                    const ProfileFavoritesWidget(),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ProfileAddressesWidget(),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ProfileSettingsWidget(onLogout: _onLogout),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 4,
        onTap: _onNavTap,
        cartCount: 2,
      ),
    );
  }
}
