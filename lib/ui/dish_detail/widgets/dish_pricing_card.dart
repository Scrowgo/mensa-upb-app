import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class DishPricingCard extends StatelessWidget {
  final double studentPrice;
  final double staffPrice;
  final double guestPrice;

  const DishPricingCard({
    super.key,
    required this.studentPrice,
    required this.staffPrice,
    required this.guestPrice,
  });

  String _formatPrice(double price) =>
      '${price.toStringAsFixed(2).replaceAll('.', ',')} €';

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final AppRadiusToken appRadius = Theme.of(
      context,
    ).extension<AppRadiusToken>()!;
    final AppSpaceToken appSpace = Theme.of(
      context,
    ).extension<AppSpaceToken>()!;
    final TextTheme appText = TextTheme.of(context);

    return Container(
      padding: EdgeInsets.all(appSpace.large),
      decoration: BoxDecoration(
        color: appColor.background,
        borderRadius: BorderRadius.circular(appRadius.medium),
        border: Border.all(color: appColor.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PREISE',
            style: appText.labelSmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: appColor.textMuted,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: appSpace.medium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Studierende', style: appText.bodyLarge),
              Text(
                _formatPrice(studentPrice),
                style: appText.titleMedium!.copyWith(
                  color: appColor.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (staffPrice > 0) ...[
            SizedBox(height: appSpace.medium),
            Divider(color: appColor.borderMuted, height: 1),
            SizedBox(height: appSpace.medium),
            _PriceRow(
              label: 'Bedienstete',
              price: _formatPrice(staffPrice),
            ),
          ],
          if (guestPrice > 0) ...[
            SizedBox(height: appSpace.small),
            _PriceRow(
              label: 'Gäste',
              price: _formatPrice(guestPrice),
            ),
          ],
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String price;

  const _PriceRow({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final TextTheme appText = TextTheme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: appText.bodyMedium!.copyWith(color: appColor.textMuted),
        ),
        Text(
          price,
          style: appText.bodyMedium!.copyWith(
            color: appColor.text,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
