
import 'package:marketplacemada/core/app_export.dart';

class CartSummaryWidget extends StatelessWidget {
  final int subtotal;
  final int deliveryFee;
  final int selectedCount;
  final VoidCallback onCheckout;

  const CartSummaryWidget({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
    required this.selectedCount,
    required this.onCheckout,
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
    final total = subtotal + deliveryFee;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Récapitulatif de la commande',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 12),
              _SummaryRow(
                label: 'Sous-total ($selectedCount articles)',
                value: '${_formatPrice(subtotal)} Ar',
                isTotal: false,
              ),
              const SizedBox(height: 8),
              _SummaryRow(
                label: 'Frais de livraison',
                value: '${_formatPrice(deliveryFee)} Ar',
                isTotal: false,
              ),
              const SizedBox(height: 12),
              const Divider(color: Color(0xFFEEEEEE), height: 1),
              const SizedBox(height: 12),
              _SummaryRow(
                label: 'Total',
                value: '${_formatPrice(total)} Ar',
                isTotal: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: selectedCount > 0 ? onCheckout : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              disabledBackgroundColor: const Color(0xFFCCCCCC),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: 'lock',
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 10),
                const Text(
                  'Passer la commande',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.isTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 15 : 14,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
            color: isTotal ? const Color(0xFF1A1A1A) : const Color(0xFF555555),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.w800 : FontWeight.w600,
            color: isTotal ? AppTheme.primary : const Color(0xFF1A1A1A),
          ),
        ),
      ],
    );
  }
}
