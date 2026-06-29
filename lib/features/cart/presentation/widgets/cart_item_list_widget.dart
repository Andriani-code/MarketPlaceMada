import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

class CartItemListWidget extends StatelessWidget {
  final List<PanierEntity> panierItems;
  final Set<int> selectedIds;
  final Function(PanierEntity, int) onQuantityChange;
  final Function(PanierEntity) onRemove;
  final Function(PanierEntity, bool) onToggle;

  const CartItemListWidget({
    super.key,
    required this.panierItems,
    required this.selectedIds,
    required this.onQuantityChange,
    required this.onRemove,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: List.generate(panierItems.length, (index) {
          final item = panierItems[index];
          return _CartItemCard(
            item: item,
            isSelected: selectedIds.contains(item.idProduit),
            onQuantityChange: (delta) => onQuantityChange(item, delta),
            onRemove: () => onRemove(item),
            onToggle: (val) => onToggle(item, val),
          );
        }),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final PanierEntity item;
  final bool isSelected;
  final Function(int) onQuantityChange;
  final VoidCallback onRemove;
  final Function(bool) onToggle;

  const _CartItemCard({
    required this.item,
    required this.isSelected,
    required this.onQuantityChange,
    required this.onRemove,
    required this.onToggle,
  });

  String _formatPrice(int price) {
    final str = price.toString();
    if (str.length > 3) {
      return '${str.substring(0, str.length - 3)} ${str.substring(str.length - 3)}';
    }
    return str;
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = item.imageUrl ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? AppTheme.primary.withAlpha(77)
              : const Color(0xFFEEEEEE),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Checkbox
          GestureDetector(
            onTap: () => onToggle(!isSelected),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primary
                      : const Color(0xFFCCCCCC),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CustomImageWidget(
              imageUrl: imageUrl,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.nomProduit ?? 'Produit',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                          height: 1.3,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onRemove,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: CustomIconWidget(
                          iconName: 'delete',
                          color: AppTheme.error,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Quantité: ${item.quantite}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${item.prixProduit != null ? _formatPrice(item.prixProduit!.toInt()) : '---'} Ar',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                    // Quantity stepper
                    Row(
                      children: [
                        _StepperButton(
                          icon: Icons.remove,
                          onTap: () => onQuantityChange(-1),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            '${item.quantite}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                        _StepperButton(
                          icon: Icons.add,
                          onTap: () => onQuantityChange(1),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _StepperButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppTheme.primaryContainer,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: AppTheme.primary.withAlpha(77)),
        ),
        child: Center(child: Icon(icon, size: 16, color: AppTheme.primary)),
      ),
    );
  }
}
