import "package:eatupb/data/repositories.dart";
import "package:eatupb/domain/models.dart";
import "package:eatupb/ui/core/theme/tokens.dart";
import "package:eatupb/ui/dish_detail/view_model/dish_detail_view_model.dart";
import "package:eatupb/ui/dish_detail/widgets/dish_detail_screen.dart";
import "package:eatupb/ui/favorites/view_model/favorites_view_model.dart";
import "package:eatupb/ui/favorites/widgets/favorites_screen.dart";
import "package:eatupb/ui/mensa_discovery/view_model/mensa_discovery_view_model.dart";
import "package:eatupb/ui/mensa_discovery/widgets/mensa_discovery_screen.dart";
import "package:go_router/go_router.dart";
import "package:material_ui/material_ui.dart";
import "package:provider/provider.dart";

import "package:eatupb/routing/routes.dart";

GoRouter createRouter() {
  return GoRouter(
    initialLocation: Routes.mensaDiscovery,
    routes: [
      // Main Navigation Scaffold with bottom navigation bar
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScaffold(navigationShell: navigationShell);
        },
        branches: [
          // Speisepläne
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.mensaDiscovery,
                name: Routes.mensaDiscoveryRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (context) => MensaDiscoveryViewModel(
                    dishRepository: context.read<DishRepository>(),
                  ),
                  builder: (context, _) => MensaDiscoveryScreen(
                    viewModel: context.read<MensaDiscoveryViewModel>(),
                  ),
                ),
              ),
            ],
          ),
          // Favoriten
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.favorites,
                name: Routes.favoritesRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (context) => FavoritesViewModel(
                    dishRepository: context.read<DishRepository>(),
                  ),
                  builder: (context, _) => FavoritesScreen(
                    viewModel: context.read<FavoritesViewModel>(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.dishDetail,
        name: Routes.dishDetailRelative,
        builder: (context, state) {
          final dish = state.extra as Dish;
          return ChangeNotifierProvider(
            create: (context) => DishDetailViewModel(
              dish: dish,
              dishRepository: context.read<DishRepository>(),
            ),
            builder: (context, _) => DishDetailScreen(
              viewModel: context.read<DishDetailViewModel>(),
            ),
          );
        },
      ),
    ],
  );
}

class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  static const navItems = [
    {'icon': Icons.restaurant_menu, 'label': 'Speiseplan'},
    {'icon': Icons.favorite, 'label': 'Favoriten'},
  ];

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final TextTheme appText = TextTheme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Eat UPB"),
        centerTitle: true,
        toolbarHeight: 40,
        actions: [
          IconButton(
            // TODO: Add onPressed functionality
            onPressed: () {},
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: appColor.border, width: 1.5)),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
            final baseStyle = appText.labelMedium;
            if (states.contains(WidgetState.selected)) {
              return baseStyle?.copyWith(
                color: appColor.primary,
                fontWeight: .bold,
              );
            }
            return baseStyle?.copyWith(fontWeight: .bold);
          }),
          indicatorColor: Colors.transparent,
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
          height: 56,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu, size: 26),
              label: "Speiseplan",
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border, size: 26),
              selectedIcon: Icon(Icons.favorite, size: 26),
              label: "Favoriten",
            ),
          ],
        ),
      ),
    );
  }
}
