import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:eatupb/ui/core/ui/dish_card.dart';
import 'package:eatupb/ui/core/ui/side_card.dart';
import 'package:material_ui/material_ui.dart';

class DishSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final int? count;
  final List<Dish> dishes;
  final bool isLarge;
  final bool Function(Dish dish) isFavorite;
  final ValueChanged<Dish> onDishTap;
  final ValueChanged<Dish> onFavoriteTap;

  const DishSection({
    super.key,
    required this.icon,
    required this.title,
    this.count,
    required this.dishes,
    this.isLarge = false,
    required this.isFavorite,
    required this.onDishTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final AppSpaceToken appSpace = Theme.of(
      context,
    ).extension<AppSpaceToken>()!;
    final TextTheme appText = TextTheme.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Row(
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
              ],
            ),
            if (count != null)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: appSpace.medium,
                  vertical: appSpace.extraSmall,
                ),
                decoration: ShapeDecoration(
                  color: appColor.primary.withValues(alpha: 0.12),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  '$count Gerichte',
                  style: appText.labelSmall!.copyWith(
                    color: appColor.primary,
                    fontWeight: .w500,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: appSpace.large),
        if (isLarge)
          ...dishes.map(
            (dish) => Padding(
              padding: EdgeInsets.only(bottom: appSpace.large),
              child: DishCard(
                dish: dish,
                isFavorite: isFavorite(dish),
                onDetailsTap: () => onDishTap(dish),
                onFavoriteTap: () => onFavoriteTap(dish),
              ),
            ),
          )
        else
          ...dishes.map(
            (dish) => Padding(
              padding: EdgeInsets.only(bottom: appSpace.small),
              child: GestureDetector(
                onTap: () => onDishTap(dish),
                child: SideCard(dish: dish),
              ),
            ),
          ),
      ],
    );
  }
}
