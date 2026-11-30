import 'package:eatupb/core/enums.dart';
import 'package:eatupb/routing/routes.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../view_model/favorites_view_model.dart';
import 'favorites_section.dart';

class FavoritesScreen extends StatefulWidget {
  final FavoritesViewModel viewModel;

  const FavoritesScreen({super.key, required this.viewModel});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  static const _categoryConfig = [
    (category: DishCategory.main, title: 'Hauptgerichte', icon: Icons.restaurant),
    (category: DishCategory.soup, title: 'Suppen & Eintöpfe', icon: Icons.soup_kitchen),
    (category: DishCategory.side, title: 'Beilagen', icon: Icons.lunch_dining),
    (category: DishCategory.dessert, title: 'Desserts', icon: Icons.icecream),
    (category: DishCategory.other, title: 'Sonstiges', icon: Icons.restaurant_menu),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.viewModel.loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final AppSpaceToken appSpace = Theme.of(
      context,
    ).extension<AppSpaceToken>()!;
    final TextTheme appText = TextTheme.of(context);

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final viewModel = widget.viewModel;
        final favorites = viewModel.filteredFavorites;

        return Column(
          children: [
            _FavoritesHeader(
              selectedMensa: viewModel.selectedMensa,
              onMensaChanged: viewModel.selectMensaFilter,
            ),
            Expanded(
              child: _buildBody(
                context: context,
                viewModel: viewModel,
                favoritesEmpty: favorites.isEmpty,
                appColor: appColor,
                appSpace: appSpace,
                appText: appText,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required FavoritesViewModel viewModel,
    required bool favoritesEmpty,
    required AppColorToken appColor,
    required AppSpaceToken appSpace,
    required TextTheme appText,
  }) {
    if (viewModel.isLoading && favoritesEmpty) {
      return Center(child: CircularProgressIndicator(color: appColor.primary));
    }

    if (viewModel.errorMessage != null && favoritesEmpty) {
      return Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Icon(Icons.error_outline, color: appColor.primary, size: 48),
            SizedBox(height: appSpace.large),
            Text(
              viewModel.errorMessage!,
              style: appText.bodyLarge!.copyWith(color: appColor.textMuted),
            ),
            SizedBox(height: appSpace.large),
            ElevatedButton(
              onPressed: viewModel.loadFavorites,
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

    if (favoritesEmpty) {
      return RefreshIndicator(
        onRefresh: viewModel.refreshFavorites,
        color: appColor.primary,
        backgroundColor: appColor.background,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.55,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: appSpace.extraLarge),
                  child: Column(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 64,
                        color: appColor.textMuted.withValues(alpha: 0.6),
                      ),
                      SizedBox(height: appSpace.large),
                      Text(
                        'Noch keine Favoriten',
                        style: appText.titleMedium!.copyWith(
                          color: appColor.text,
                          fontWeight: .w600,
                        ),
                      ),
                      SizedBox(height: appSpace.small),
                      Text(
                        'Markiere Gerichte im Speiseplan mit\ndem Herz-Symbol, um sie hier zu speichern.',
                        textAlign: TextAlign.center,
                        style: appText.bodyMedium!.copyWith(
                          color: appColor.textMuted,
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

    return RefreshIndicator(
      onRefresh: viewModel.refreshFavorites,
      color: appColor.primary,
      backgroundColor: appColor.background,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          appSpace.large,
          appSpace.large,
          appSpace.large,
          appSpace.extraLarge,
        ),
        child: Column(
          children: [
            for (final config in _categoryConfig)
              if (viewModel.favoritesByCategory(config.category).isNotEmpty)
                FavoritesSection(
                  title: config.title,
                  icon: config.icon,
                  dishes: viewModel.favoritesByCategory(config.category),
                  isExpanded: viewModel.isSectionExpanded(config.category),
                  onToggleExpanded: () =>
                      viewModel.toggleSection(config.category),
                  availableTodayMensa: viewModel.availableTodayMensa,
                  onDishTap: (dish) {
                    context.pushNamed(
                      Routes.dishDetailRelative,
                      extra: dish,
                    );
                  },
                  onUnfavorite: viewModel.unfavorite,
                ),
          ],
        ),
      ),
    );
  }
}

class _FavoritesHeader extends StatelessWidget {
  final Mensa? selectedMensa;
  final ValueChanged<Mensa?> onMensaChanged;

  const _FavoritesHeader({
    required this.selectedMensa,
    required this.onMensaChanged,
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

    return Container(
      decoration: BoxDecoration(
        color: appColor.backgroundDark.withValues(alpha: 0.8),
        border: Border(
          bottom: BorderSide(color: appColor.border),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: appSpace.large,
        vertical: appSpace.medium,
      ),
      child: Row(
        children: [
          Text(
            'Favoriten',
            style: appText.headlineSmall!.copyWith(
              color: appColor.primary,
              fontWeight: .bold,
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: appSpace.medium,
              vertical: appSpace.extraSmall,
            ),
            decoration: ShapeDecoration(
              color: appColor.background,
              shape: StadiumBorder(
                side: BorderSide(
                  color: appColor.primary.withValues(alpha: 0.35),
                ),
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<Mensa?>(
                value: selectedMensa,
                icon: Icon(Icons.arrow_drop_down, color: appColor.primary),
                dropdownColor: appColor.background,
                style: appText.labelLarge!.copyWith(
                  color: appColor.text,
                  fontWeight: .w600,
                ),
                isDense: true,
                onChanged: onMensaChanged,
                items: [
                  const DropdownMenuItem<Mensa?>(
                    value: null,
                    child: Text('Alle Mensen'),
                  ),
                  ...Mensa.values.map(
                    (mensa) => DropdownMenuItem<Mensa?>(
                      value: mensa,
                      child: Text(mensa.displayName),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
