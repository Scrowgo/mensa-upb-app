import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class DishNutritionSection extends StatelessWidget {
  final NutritionInfo nutritionInfo;

  const DishNutritionSection({super.key, required this.nutritionInfo});

  String _formatGrams(double? value) => value != null
      ? '${value.toStringAsFixed(1).replaceAll('.', ',')} g'
      : '-';

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final AppSpaceToken appSpace = Theme.of(
      context,
    ).extension<AppSpaceToken>()!;
    final TextTheme appText = TextTheme.of(context);

    final energyValue = nutritionInfo.energyKcal != null
        ? '${nutritionInfo.energyKcal!.round()} kcal'
        : '-';

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            Icon(Icons.analytics, color: appColor.primary, size: 22),
            SizedBox(width: appSpace.small),
            Text(
              'Inhaltsstoffe / Nährwerte',
              style: appText.titleMedium!.copyWith(
                color: appColor.text,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
        SizedBox(height: appSpace.medium),
        GridView.count(
          padding: EdgeInsets.all(0),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: appSpace.medium,
          crossAxisSpacing: appSpace.medium,
          childAspectRatio: 2.0,
          children: [
            _NutritionCard(label: 'Energie', value: energyValue),
            _NutritionCard(
              label: 'Fett',
              value: _formatGrams(nutritionInfo.fatGrams),
            ),
            _NutritionCard(
              label: 'Kohlenh.',
              value: _formatGrams(nutritionInfo.carbsGrams),
            ),
            _NutritionCard(
              label: 'Eiweiß',
              value: _formatGrams(nutritionInfo.proteinGrams),
            ),
          ],
        ),
      ],
    );
  }
}

class _NutritionCard extends StatelessWidget {
  final String label;
  final String value;

  const _NutritionCard({required this.label, required this.value});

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
      padding: EdgeInsets.all(appSpace.medium),
      decoration: BoxDecoration(
        color: appColor.background,
        borderRadius: BorderRadius.circular(appRadius.small),
        border: Border.all(color: appColor.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label.toUpperCase(),
            style: appText.labelSmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: appColor.textMuted,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: appSpace.extraSmall),
          Text(
            value,
            style: appText.titleMedium!.copyWith(
              fontWeight: FontWeight.bold,
              color: appColor.text,
            ),
          ),
        ],
      ),
    );
  }
}
