import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminProductsScreen extends StatefulWidget {
  const AdminProductsScreen({super.key});

  @override
  State<AdminProductsScreen> createState() => _AdminProductsScreenState();
}

class _AdminProductsScreenState extends State<AdminProductsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminProducts());
  }

  String _formatPrice(dynamic price) {
    final p = (price is num) ? price.toInt() : 0;
    if (p >= 1000) {
      final t = p ~/ 1000;
      final r = p % 1000;
      return r == 0 ? '$t 000' : '$t ${r.toString().padLeft(3, '0')}';
    }
    return '$p';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Produits', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
      ),
      body: BlocConsumer<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is AdminActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AdminProductsLoaded) {
            final products = state.products;
            if (products.isEmpty) {
              return const Center(child: Text('Aucun produit'));
            }
            return RefreshIndicator(
              onRefresh: () async => context.read<AdminBloc>().add(LoadAdminProducts()),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: products.length,
                itemBuilder: (context, index) => _buildProductCard(products[index]),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final statut = product['statut_produit'] as String? ?? 'ACTIF';
    final isActif = statut == 'ACTIF';
    final images = product['images_produits'] as List<dynamic>?;
    final imageUrl = (images != null && images.isNotEmpty) ? images.first['image_url'] as String? : null;
    final categorie = product['categories'] is Map ? (product['categories'] as Map)['nom'] as String? : null;
    final vendeur = product['vendeurs'] is Map ? (product['vendeurs'] as Map)['nom_boutique'] as String? : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showProductActions(product['id_produit'] as int, product['nom'] as String? ?? '', isActif),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CustomImageWidget(imageUrl: imageUrl ?? '', width: 64, height: 64, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product['nom'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text('${_formatPrice(product['prix'])} Ar', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                        const SizedBox(width: 8),
                        Text('Stock: ${product['stock'] ?? 0}', style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA))),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        if (categorie != null) Text(categorie, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                        if (categorie != null && vendeur != null) Text(' • ', style: const TextStyle(fontSize: 11, color: Color(0xFFCCCCCC))),
                        if (vendeur != null) Text(vendeur, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActif ? const Color(0xFFE8F5E8) : const Color(0xFFFDEDED),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(isActif ? 'ACTIF' : 'SUSPENDU', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                  color: isActif ? AppTheme.primary : AppTheme.error)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProductActions(int id, String nom, bool isActif) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(nom, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              ListTile(
                leading: Icon(isActif ? Icons.block : Icons.check_circle, color: isActif ? AppTheme.error : AppTheme.primary),
                title: Text(isActif ? 'Suspendre le produit' : 'Réactiver le produit'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.read<AdminBloc>().add(UpdateProductStatut(id: id, statut: isActif ? 'SUSPENDU' : 'ACTIF'));
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_forever, color: AppTheme.error),
                title: const Text('Supprimer définitivement'),
                onTap: () {
                  Navigator.pop(ctx);
                  showDialog(
                    context: context,
                    builder: (dCtx) => AlertDialog(
                      title: const Text('Supprimer ?'),
                      content: Text('Supprimer "$nom" définitivement ?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(dCtx), child: const Text('Annuler')),
                        ElevatedButton(
                          onPressed: () { Navigator.pop(dCtx); context.read<AdminBloc>().add(DeleteAdminProduct(id)); },
                          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
                          child: const Text('Supprimer'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}