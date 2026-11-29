import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../view_model/dish_detail_view_model.dart';
import 'dish_detail_top_bar.dart';
import 'dish_dietary_badges.dart';
import 'dish_hero_image.dart';
import 'dish_info_chip_section.dart';
import 'dish_nutrition_section.dart';
import 'dish_pricing_card.dart';

class DishDetailScreen extends StatefulWidget {
  final DishDetailViewModel viewModel;

  const DishDetailScreen({super.key, required this.viewModel});

  @override
  State<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends State<DishDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.viewModel.loadFavoriteStatus();
    });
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

    final dish = widget.viewModel.dish;

    return Scaffold(
      backgroundColor: appColor.backgroundDark,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                DishHeroImage(imageUrl: dish.imageUrl),
                Transform.translate(
                  offset: const Offset(0, -24),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: appColor.backgroundDark,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(appRadius.medium),
                        topRight: Radius.circular(appRadius.medium),
                      ),
                    ),
                    padding: EdgeInsets.all(appSpace.large),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          dish.name,
                          style: appText.headlineSmall!.copyWith(
                            color: appColor.text,
                            fontWeight: .bold,
                          ),
                        ),
                        SizedBox(height: appSpace.small),
                        Row(
                          children: [
                            Icon(
                              Icons.storefront,
                              color: appColor.primary,
                              size: 18,
                            ),
                            SizedBox(width: appSpace.small),
                            Text(
                              dish.mensa.displayName.toUpperCase(),
                              style: appText.labelSmall!.copyWith(
                                color: appColor.primary,
                                fontWeight: .bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: appSpace.large),
                        if (dish.tags.isNotEmpty) ...[
                          DishDietaryBadges(tags: dish.tags),
                          SizedBox(height: appSpace.extraLarge),
                        ],
                        DishPricingCard(
                          studentPrice: dish.studentPrice,
                          staffPrice: dish.staffPrice,
                          guestPrice: dish.guestPrice,
                        ),
                        SizedBox(height: appSpace.extraLarge),
                        if (widget.viewModel.hasNutritionInfo) ...[
                          DishNutritionSection(
                            nutritionInfo: dish.nutritionInfo,
                          ),
                          SizedBox(height: appSpace.extraLarge),
                        ],
                        if (dish.allergens.isNotEmpty) ...[
                          DishInfoChipSection(
                            title: 'Allergene',
                            items: dish.allergens
                                .map((a) => '${a.code}: ${a.nameDe}')
                                .toList(),
                          ),
                          SizedBox(height: appSpace.extraLarge),
                        ],
                        if (dish.additives.isNotEmpty) ...[
                          DishInfoChipSection(
                            title: 'Zusatzstoffe',
                            items: dish.additives
                                .map((a) => '${a.code}: ${a.nameDe}')
                                .toList(),
                          ),
                          SizedBox(height: appSpace.extraLarge),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ListenableBuilder(
              listenable: widget.viewModel,
              builder: (context, _) => DishDetailTopBar(
                isFavorite: widget.viewModel.isFavorite,
                onBackTap: () => context.pop(),
                onFavoriteTap: widget.viewModel.toggleFavorite,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
