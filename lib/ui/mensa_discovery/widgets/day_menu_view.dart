import 'package:eatupb/core/enums.dart';
import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

import 'dish_section.dart';

class DayMenuView extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final List<Dish> dishes;
  final bool Function(Dish dish) isFavorite;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<Dish> onDishTap;
  final ValueChanged<Dish> onFavoriteTap;

  const DayMenuView({
    super.key,
    required this.isLoading,
    this.errorMessage,
    required this.dishes,
    required this.isFavorite,
    required this.onRefresh,
    required this.onRetry,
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

    if (isLoading && dishes.isEmpty) {
      return Center(child: CircularProgressIndicator(color: appColor.primary));
    }

    if (errorMessage != null && dishes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Icon(Icons.error_outline, color: appColor.primary, size: 48),
            SizedBox(height: appSpace.large),
            Text(
              errorMessage!,
              style: appText.bodyLarge!.copyWith(color: appColor.textMuted),
            ),
            SizedBox(height: appSpace.large),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: appColor.primary,
                foregroundColor: appColor.onPrimary,
              ),
              child: const Text('Erneut versuchen'),
            ),
          ],
        ),
      );
    }

    if (dishes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Icon(Icons.no_meals, color: appColor.textMuted, size: 64),
            SizedBox(height: appSpace.large),
            Text(
              'Keine Gerichte verfügbar',
              style: appText.titleMedium!.copyWith(color: appColor.textMuted),
            ),
            SizedBox(height: appSpace.small),
            Text(
              'An diesem Tag gibt es keinen Speiseplan.',
              style: appText.bodyMedium!.copyWith(color: appColor.textMuted),
            ),
          ],
        ),
      );
    }

    final mainDishes = dishes
        .where((d) => d.category == DishCategory.main)
        .toList();
    final soups = dishes.where((d) => d.category == DishCategory.soup).toList();
    final sides = dishes.where((d) => d.category == DishCategory.side).toList();
    final desserts = dishes
        .where((d) => d.category == DishCategory.dessert)
        .toList();

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: appColor.primary,
      backgroundColor: appColor.background,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          appSpace.large,
          appSpace.extraLarge,
          appSpace.large,
          112,
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            if (mainDishes.isNotEmpty) ...[
              DishSection(
                icon: Icons.restaurant,
                title: 'Hauptgerichte',
                count: mainDishes.length,
                dishes: mainDishes,
                isLarge: true,
                isFavorite: isFavorite,
                onDishTap: onDishTap,
                onFavoriteTap: onFavoriteTap,
              ),
              SizedBox(height: appSpace.extraLarge),
            ],
            if (soups.isNotEmpty) ...[
              DishSection(
                icon: Icons.soup_kitchen,
                title: 'Suppen & Eintöpfe',
                count: soups.length,
                dishes: soups,
                isLarge: true,
                isFavorite: isFavorite,
                onDishTap: onDishTap,
                onFavoriteTap: onFavoriteTap,
              ),
              SizedBox(height: appSpace.extraLarge),
            ],
            if (sides.isNotEmpty) ...[
              DishSection(
                icon: Icons.lunch_dining,
                title: 'Beilagen',
                dishes: sides,
                isLarge: false,
                isFavorite: isFavorite,
                onDishTap: onDishTap,
                onFavoriteTap: onFavoriteTap,
              ),
              SizedBox(height: appSpace.extraLarge),
            ],
            if (desserts.isNotEmpty)
              DishSection(
                icon: Icons.icecream,
                title: 'Desserts',
                dishes: desserts,
                isLarge: false,
                isFavorite: isFavorite,
                onDishTap: onDishTap,
                onFavoriteTap: onFavoriteTap,
              ),
          ],
        ),
      ),
    );
  }
}
