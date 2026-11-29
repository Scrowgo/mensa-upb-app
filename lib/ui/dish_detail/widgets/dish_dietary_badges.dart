import 'package:eatupb/core/enums.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class DishDietaryBadges extends StatelessWidget {
  final List<DishTag> tags;

  const DishDietaryBadges({super.key, required this.tags});

  IconData _iconForTag(DishTag tag) {
    switch (tag) {
      case DishTag.vegan:
      case DishTag.vegetarian:
        return Icons.eco;
      case DishTag.meat:
        return Icons.restaurant;
      case DishTag.fish:
        return Icons.set_meal;
      case DishTag.special:
        return Icons.local_fire_department;
    }
  }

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

    return Wrap(
      spacing: appSpace.small,
      runSpacing: appSpace.small,
      children: tags.map((tag) {
        final isPlantBased = tag == DishTag.vegan || tag == DishTag.vegetarian;
        final foregroundColor = isPlantBased
            ? appColor.primary
            : appColor.textMuted;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: appSpace.medium,
            vertical: appSpace.small,
          ),
          decoration: BoxDecoration(
            color: isPlantBased
                ? appColor.primary.withValues(alpha: 0.12)
                : appColor.backgroundLight.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(appRadius.small),
            border: Border.all(
              color: isPlantBased
                  ? appColor.primary.withValues(alpha: 0.25)
                  : appColor.borderMuted,
            ),
          ),
          child: Row(
            mainAxisSize: .min,
            children: [
              Icon(_iconForTag(tag), size: 18, color: foregroundColor),
              SizedBox(width: appSpace.extraSmall),
              Text(
                tag.displayName.toUpperCase(),
                style: appText.labelSmall!.copyWith(
                  color: foregroundColor,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
