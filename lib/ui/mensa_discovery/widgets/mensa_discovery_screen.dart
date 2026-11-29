import 'package:eatupb/routing/routes.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../view_model/mensa_discovery_view_model.dart';
import 'day_menu_view.dart';
import 'mensa_selector.dart';
import 'week_date_picker.dart';

class MensaDiscoveryScreen extends StatefulWidget {
  final MensaDiscoveryViewModel viewModel;

  const MensaDiscoveryScreen({super.key, required this.viewModel});

  @override
  State<MensaDiscoveryScreen> createState() => _MensaDiscoveryScreenState();
}

class _MensaDiscoveryScreenState extends State<MensaDiscoveryScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.viewModel.selectedDayIndex,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.viewModel.loadDishes();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDaySelected(int index) {
    widget.viewModel.selectDay(index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppSpaceToken appSpace = Theme.of(
      context,
    ).extension<AppSpaceToken>()!;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final viewModel = widget.viewModel;
        return Stack(
          children: [
            Column(
              children: [
                WeekDatePicker(
                  weekDays: viewModel.weekDays,
                  selectedDayIndex: viewModel.selectedDayIndex,
                  onDaySelected: _onDaySelected,
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: viewModel.weekDays.length,
                    onPageChanged: viewModel.selectDay,
                    itemBuilder: (context, index) {
                      return DayMenuView(
                        isLoading: viewModel.isLoading,
                        errorMessage: viewModel.errorMessage,
                        dishes: viewModel.dishesForDay(index),
                        isFavorite: viewModel.isFavorite,
                        onRefresh: viewModel.refreshDishes,
                        onRetry: viewModel.loadDishes,
                        onDishTap: (dish) {
                          context.pushNamed(
                            Routes.dishDetailRelative,
                            extra: dish,
                          );
                        },
                        onFavoriteTap: viewModel.toggleFavorite,
                      );
                    },
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: appSpace.extraLarge,
              left: appSpace.extraLarge,
              right: appSpace.extraLarge,
              child: MensaSelector(
                selectedMensa: viewModel.selectedMensa,
                onPrevious: () => viewModel.switchMensa(-1),
                onNext: () => viewModel.switchMensa(1),
              ),
            ),
          ],
        );
      },
    );
  }
}
