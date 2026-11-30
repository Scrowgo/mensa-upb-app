import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

import 'favorite_dish_card.dart';

class FavoritesSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<FavoriteDish> dishes;
  final bool isExpanded;
  final VoidCallback onToggleExpanded;
  final String? Function(FavoriteDish dish) availableTodayMensa;
  final ValueChanged<FavoriteDish> onDishTap;
  final ValueChanged<FavoriteDish> onUnfavorite;

  const FavoritesSection({
    super.key,
    required this.title,
    required this.icon,
    required this.dishes,
    required this.isExpanded,
    required this.onToggleExpanded,
    required this.availableTodayMensa,
    required this.onDishTap,
    required this.onUnfavorite,
  });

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

    return Padding(
      padding: EdgeInsets.only(bottom: appSpace.large),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          InkWell(
            onTap: onToggleExpanded,
            borderRadius: BorderRadius.circular(appRadius.small),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: appSpace.small),
              child: Row(
                children: [
                  Icon(icon, color: appColor.primary, size: 20),
                  SizedBox(width: appSpace.small),
                  Text(
                    title,
                    style: appText.titleMedium!.copyWith(
                      color: appColor.text,
                      fontWeight: .bold,
                    ),
                  ),
                  SizedBox(width: appSpace.small),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: appSpace.small,
                      vertical: appSpace.extraSmall / 2,
                    ),
                    decoration: ShapeDecoration(
                      color: appColor.primary.withValues(alpha: 0.12),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      '${dishes.length}',
                      style: appText.labelSmall!.copyWith(
                        color: appColor.primary,
                        fontWeight: .w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: appColor.textMuted,
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: EdgeInsets.only(top: appSpace.small),
              child: GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: appSpace.medium,
                  mainAxisSpacing: appSpace.medium,
                ),
                itemCount: dishes.length,
                itemBuilder: (context, index) {
                  final dish = dishes[index];
                  return FavoriteDishCard(
                    dish: dish,
                    availableTodayMensa: availableTodayMensa(dish),
                    onTap: () => onDishTap(dish),
                    onUnfavorite: () => onUnfavorite(dish),
                  );
                },
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
