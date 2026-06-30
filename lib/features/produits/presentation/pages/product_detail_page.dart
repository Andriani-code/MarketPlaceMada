import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../app/router/app_router.dart';
import '../../../panier/presentation/bloc/panier_bloc.dart';
import '../../../panier/presentation/bloc/panier_event.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../favoris/presentation/bloc/favori_bloc.dart';
import '../../../favoris/presentation/bloc/favori_event.dart';
import '../../../favoris/presentation/bloc/favori_state.dart';
import '../../../favoris/domain/entities/favori_entity.dart';
import '../../../avis/presentation/bloc/avis_bloc.dart';
import '../../../avis/presentation/bloc/avis_event.dart';
import '../../../avis/presentation/bloc/avis_state.dart';
import '../../../avis/domain/entities/avis_entity.dart';
import '../../domain/entities/produit_entity.dart';
import '../../presentation/bloc/produit_bloc.dart';
import '../../presentation/bloc/produit_event.dart';
import '../../presentation/bloc/produit_state.dart';

class ProductDetailPage extends StatefulWidget {
  final ProduitEntity product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentImageIndex = 0;
  int _quantity = 1;
  bool _isDescriptionExpanded = false;
  bool _addedToCart = false;

  final PageController _pageController = PageController();

  // Mock data for fallback
  final List<Map<String, dynamic>> _mockImages = [
    {
      'url': 'https://img.rocket.new/generatedImages/rocket_gen_img_1d384e371-1777109344743.png',
      'label': 'Vue de face du produit',
    },
    {
      'url': 'https://images.unsplash.com/photo-1603043892770-b510f0fb0673',
      'label': 'Vue de côté',
    },
    {
      'url': 'https://img.rocket.new/generatedImages/rocket_gen_img_1af089884-1772732598706.png',
      'label': 'Détail du produit',
    },
  ];



  String _formatPrice(double price) {
    final formatted = price.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]} ',
    );
    return '$formatted Ar';
  }

  void _addToCart() {
    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      context.push(AppRoutes.loginScreen);
      return;
    }

    setState(() => _addedToCart = true);

    context.read<PanierBloc>().add(
      AddToPanierWithCheck(
        idClient: authState.user.id,
        idProduit: widget.product.idProduit,
        idVendeur: widget.product.idVendeur,
        quantite: _quantity,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '$_quantity article(s) ajouté(s) au panier',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                context.push(AppRoutes.cartScreen);
              },
              child: Text(
                'Voir',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        duration: const Duration(seconds: 3),
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _addedToCart = false);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<ProduitBloc>().add(LoadProduitDetails(widget.product.idProduit));
    context.read<AvisBloc>().add(LoadAvis(widget.product.idProduit));
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<AvisBloc>().add(CheckClientReview(widget.product.idProduit, authState.user.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProduitBloc, ProduitState>(
      builder: (context, state) {
        if (state is ProduitLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is ProduitDetailError) {
          return Scaffold(
            body: Center(child: Text(state.message)),
          );
        } else if (state is ProduitDetailLoaded) {
          return _buildProductDetail(state.produit);
        }

        // Fallback to provided product if bloc hasn't loaded yet or failed
        return _buildProductDetail(widget.product);
      },
    );
  }

  Widget _buildProductDetail(ProduitEntity product) {
    final images = product.imageUrl != null ? [product.imageUrl!] : _mockImages.map((e) => e['url'] as String).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 340,
                pinned: true,
                backgroundColor: Colors.white,
                leading: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(30),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFF1A1A1A),
                      size: 20,
                    ),
                  ),
                ),
                actions: [
                  BlocBuilder<FavoriBloc, FavoriState>(
                    builder: (context, favState) {
                      final isFav = favState is FavoriLoaded &&
                          favState.favoris.any(
                            (f) => f.idProduit == widget.product.idProduit,
                          );
                      return GestureDetector(
                        onTap: () {
                          final authState =
                              context.read<AuthBloc>().state;
                          if (authState is AuthAuthenticated) {
                            context.read<FavoriBloc>().add(ToggleFavori(
                                  idClient: authState.user.id,
                                  idProduit: widget.product.idProduit,
                                ));
                          } else {
                            context.push(AppRoutes.loginScreen);
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(30),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            isFav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFav
                                ? Colors.red.shade400
                                : Colors.grey.shade500,
                            size: 20,
                          ),
                        ),
                      );
                    },
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      margin: const EdgeInsets.only(
                        right: 12,
                        top: 8,
                        bottom: 8,
                      ),
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(30),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.share_outlined,
                        color: Colors.grey.shade600,
                        size: 20,
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: _buildImageCarousel(images),
                ),
              ),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProductInfoSection(product),
                    const SizedBox(height: 12),
                    _buildDescriptionSection(product.description ?? ''),
                    const SizedBox(height: 12),
                    _buildVendorSection(product),
                    const SizedBox(height: 12),
                    _buildRatingsSection(product),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
          Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomBar(product)),
        ],
      ),
    );
  }

  Widget _buildImageCarousel(List<String> images) {
    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: images.length,
          onPageChanged: (i) => setState(() => _currentImageIndex = i),
          itemBuilder: (context, index) {
            return Image.network(
              images[index],
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey.shade100,
                child: Icon(
                  Icons.image_outlined,
                  color: Colors.grey.shade300,
                  size: 60,
                ),
              ),
            );
          },
        ),
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(images.length, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentImageIndex == i ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _currentImageIndex == i
                      ? AppTheme.primary
                      : Colors.white.withAlpha(180),
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildProductInfoSection(ProduitEntity product) {
    final stock = product.stock;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Artisanat',
              style: GoogleFonts.dmSans(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            product.nom,
            style: GoogleFonts.dmSans(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1A1A),
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatPrice(product.prix),
                style: GoogleFonts.dmSans(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: stock > 0
                      ? const Color(0xFFE8F5E9)
                      : const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  stock > 0 ? 'En stock ($stock)' : 'Rupture de stock',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: stock > 0 ? AppTheme.success : AppTheme.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ...List.generate(5, (i) {
                final note = product.noteMoyenne ?? 0;
                return Icon(
                  i < note.floor()
                      ? Icons.star_rounded
                      : (i < note
                            ? Icons.star_half_rounded
                            : Icons.star_outline_rounded),
                  color: AppTheme.accent,
                  size: 18,
                );
              }),
              const SizedBox(width: 6),
              Text(
                '${product.noteMoyenne?.toStringAsFixed(1) ?? '0.0'}',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '(${product.nombreAvis ?? 0} avis)',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                'Quantité :',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    _QuantityButton(
                      icon: Icons.remove_rounded,
                      onTap: () {
                        if (_quantity > 1) setState(() => _quantity--);
                      },
                    ),
                    Container(
                      width: 40,
                      alignment: Alignment.center,
                      child: Text(
                        '$_quantity',
                        style: GoogleFonts.dmSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    _QuantityButton(
                      icon: Icons.add_rounded,
                      onTap: () {
                        if (_quantity < stock) setState(() => _quantity++);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(String description) {
    final isLong = description.length > 200;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Description',
            style: GoogleFonts.dmSans(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 10),
          AnimatedCrossFade(
            firstChild: Text(
              description.length > 200
                  ? '${description.substring(0, 200)}...'
                  : description,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: const Color(0xFF555555),
                height: 1.6,
              ),
            ),
            secondChild: Text(
              description,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: const Color(0xFF555555),
                height: 1.6,
              ),
            ),
            crossFadeState: _isDescriptionExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
          if (isLong) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => setState(
                () => _isDescriptionExpanded = !_isDescriptionExpanded,
              ),
              child: Text(
                _isDescriptionExpanded ? 'Voir moins' : 'Voir plus',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildVendorSection(ProduitEntity product) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Vendeur',
            style: GoogleFonts.dmSans(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => context.push(
              AppRoutes.vendeurPublicProfile,
              extra: product.idVendeur ?? '',
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.primaryContainer,
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Container(
                      color: AppTheme.primaryContainer,
                      alignment: Alignment.center,
                      child: Text(
                        (product.nomVendeur ?? 'V').substring(0, 1),
                        style: GoogleFonts.dmSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.nomVendeur ?? 'Vendeur inconnu',
                        style: GoogleFonts.dmSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: AppTheme.accent,
                            size: 14,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            'Artisan vérifié',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => context.push(
                    AppRoutes.vendeurPublicProfile,
                    extra: product.idVendeur ?? '',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primary,
                    side: const BorderSide(color: AppTheme.primary),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Visiter',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Boutique spécialisée dans l'artisanat malgache de haute qualité.",
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingsSection(ProduitEntity product) {
    final note = product.noteMoyenne ?? 0;
    final nbAvis = product.nombreAvis ?? 0;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Avis clients',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              GestureDetector(
                onTap: () => _navigateToAvisForm(product),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.edit_outlined, size: 14, color: AppTheme.primary),
                      const SizedBox(width: 4),
                      Text(
                        'Donner mon avis',
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Column(
                children: [
                  Text(
                    note.toStringAsFixed(1),
                    style: GoogleFonts.dmSans(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  Row(
                    children: List.generate(5, (i) {
                      return Icon(
                        i < note.floor()
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: AppTheme.accent,
                        size: 14,
                      );
                    }),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$nbAvis avis',
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [5, 4, 3, 2, 1].map((star) {
                    final pct = star == 5
                        ? 0.72
                        : star == 4
                        ? 0.18
                        : star == 3
                        ? 0.06
                        : star == 2
                        ? 0.02
                        : 0.02;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Text(
                            '$star',
                            style: GoogleFonts.dmSans(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.star_rounded,
                            color: AppTheme.accent,
                            size: 11,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: pct,
                                backgroundColor: Colors.grey.shade200,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.accent,
                                ),
                                minHeight: 6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(height: 1),
          const SizedBox(height: 16),
          BlocBuilder<AvisBloc, AvisState>(
            builder: (context, state) {
              if (state is AvisLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is AvisLoaded) {
                final avis = state.avis;
                if (avis.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'Aucun avis pour le moment. Soyez le premier à donner votre avis !',
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return Column(
                  children: avis.take(3).map((a) => _buildReviewItem(a)).toList(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  void _navigateToAvisForm(ProduitEntity product) {
    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      context.push(AppRoutes.loginScreen);
      return;
    }
    context.push(
      AppRoutes.avisForm,
      extra: {
        'idProduit': product.idProduit,
        'nomProduit': product.nom,
      },
    );
  }

  Widget _buildReviewItem(AvisEntity review) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: review.photoClient != null
                    ? ClipOval(
                        child: Image.network(review.photoClient!, fit: BoxFit.cover),
                      )
                    : Text(
                        (review.nomClient ?? 'A').substring(0, 1).toUpperCase(),
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.nomClient ?? 'Client',
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A1A),
                      ),
                    ),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (i) => Icon(
                            i < review.note
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: AppTheme.accent,
                            size: 12,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          review.dateAvis != null
                              ? _formatDate(review.dateAvis!)
                              : '',
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (review.commentaire != null && review.commentaire!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              review.commentaire!,
              style: GoogleFonts.dmSans(
                fontSize: 13,
                color: const Color(0xFF555555),
                height: 1.5,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Divider(height: 1, color: Colors.grey.shade100),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) return "Aujourd'hui";
    if (diff.inDays == 1) return 'Hier';
    if (diff.inDays < 7) return 'Il y a ${diff.inDays} jours';
    if (diff.inDays < 30) return 'Il y a ${(diff.inDays / 7).floor()} semaines';
    return 'Il y a ${(diff.inDays / 30).floor()} mois';
  }

  Widget _buildBottomBar(ProduitEntity product) {
    final stock = product.stock;
    final total = product.prix * _quantity;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total',
                style: GoogleFonts.dmSans(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
              Text(
                _formatPrice(total),
                style: GoogleFonts.dmSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: ElevatedButton(
                onPressed: stock > 0 ? _addToCart : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _addedToCart
                      ? AppTheme.success
                      : AppTheme.primary,
                  disabledBackgroundColor: Colors.grey.shade300,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _addedToCart
                          ? Icons.check_rounded
                          : Icons.shopping_cart_outlined,
                      size: 18,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _addedToCart ? 'Ajouté !' : 'Ajouter au panier',
                      style: GoogleFonts.dmSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        child: Icon(icon, size: 18, color: AppTheme.primary),
      ),
    );
  }
}
