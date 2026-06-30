import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class VendeurPublicProfileScreen extends StatefulWidget {
  final String idVendeur;

  const VendeurPublicProfileScreen({super.key, required this.idVendeur});

  @override
  State<VendeurPublicProfileScreen> createState() => _VendeurPublicProfileScreenState();
}

class _VendeurPublicProfileScreenState extends State<VendeurPublicProfileScreen> {
  Map<String, dynamic>? _vendeur;
  List<Map<String, dynamic>> _produits = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final client = sl<supabase.SupabaseClient>();
      final vendeurResp = await client
          .from('vendeurs')
          .select('*, utilisateurs!inner(*)')
          .eq('id', widget.idVendeur)
          .maybeSingle();
      final produitsResp = await client
          .from('produits')
          .select('id_produit, nom, prix, stock, note_moyenne, nombre_avis, images_produits(image_url)')
          .eq('id_vendeur', widget.idVendeur)
          .eq('statut_produit', 'ACTIF')
          .order('date_ajout', ascending: false);
      if (mounted) {
        setState(() {
          _vendeur = vendeurResp;
          _produits = (produitsResp as List).cast<Map<String, dynamic>>();
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _loading = false);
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

  String _productImage(Map<String, dynamic> produit) {
    final images = produit['images_produits'] as List<dynamic>?;
    if (images != null && images.isNotEmpty) {
      return images.first['image_url'] as String? ?? '';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _vendeur == null
                ? const Center(child: Text('Vendeur introuvable'))
                : CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        expandedHeight: 200,
                        pinned: true,
                        backgroundColor: Colors.white,
                        leading: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: Colors.black.withAlpha(30), blurRadius: 8, offset: const Offset(0, 2))],
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_rounded, size: 20),
                              onPressed: () => context.pop(),
                            ),
                          ),
                        ),
                        flexibleSpace: FlexibleSpaceBar(
                          background: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [AppTheme.primary, AppTheme.primaryLight],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 3),
                                  ),
                                  child: Center(
                                    child: Text(
                                      ((_vendeur!['utilisateurs'] as Map)['prenom'] as String? ?? 'V')[0].toUpperCase(),
                                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.primary),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _vendeur!['nom_boutique'] as String? ?? 'Boutique',
                                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${_produits.length} produit(s)',
                                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                                ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (_vendeur!['description'] != null && (_vendeur!['description'] as String).isNotEmpty)
                        SliverToBoxAdapter(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            color: Colors.white,
                            child: Text(
                              _vendeur!['description'] as String,
                              style: const TextStyle(fontSize: 13, color: Color(0xFF555555), height: 1.5),
                            ),
                          ),
                        ),
                      if (_produits.isEmpty)
                        const SliverFillRemaining(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.inventory_2_outlined, size: 48, color: Color(0xFFCCCCCC)),
                                SizedBox(height: 12),
                                Text('Aucun produit pour le moment', style: TextStyle(fontSize: 14, color: Color(0xFF888888))),
                              ],
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.all(16),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => _buildProductCard(_produits[index]),
                              childCount: _produits.length,
                            ),
                          ),
                        ),
                    ],
                  ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> produit) {
    final nom = produit['nom'] as String? ?? '';
    final prix = (produit['prix'] as num?)?.toDouble() ?? 0;
    final stock = produit['stock'] as int? ?? 0;
    final imageUrl = _productImage(produit);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push(AppRoutes.productDetailPage, extra: _produitEntity(produit)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
              child: CustomImageWidget(imageUrl: imageUrl, width: 100, height: 100, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nom, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: AppTheme.accent, size: 14),
                        const SizedBox(width: 3),
                        Text((produit['note_moyenne'] as num?)?.toStringAsFixed(1) ?? '-',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF777777))),
                        const SizedBox(width: 8),
                        Text('Stock: $stock', style: const TextStyle(fontSize: 11, color: Color(0xFFAAAAAA))),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('${_formatPrice(prix)} Ar',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ProduitEntity _produitEntity(Map<String, dynamic> json) {
    return ProduitEntity(
      idProduit: json['id_produit'] as int,
      nom: json['nom'] as String? ?? '',
      prix: (json['prix'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      imageUrl: _productImage(json),
      idVendeur: widget.idVendeur,
    );
  }
}