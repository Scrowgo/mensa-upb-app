import 'package:animations/animations.dart';
import 'package:eatupb/data/repositories.dart';
import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:eatupb/ui/core/ui/dish_card.dart';
import 'package:eatupb/ui/core/ui/side_card.dart';
import 'package:eatupb/ui/dish_detail/view_model/dish_detail_view_model.dart';
import 'package:eatupb/ui/dish_detail/widgets/dish_detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DishSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final int? count;
  final List<Dish> dishes;
  final bool isLarge;
  final bool Function(Dish dish) isFavorite;
  final ValueChanged<Dish> onFavoriteTap;

  const DishSection({
    super.key,
    required this.icon,
    required this.title,
    this.count,
    required this.dishes,
    this.isLarge = false,
    required this.isFavorite,
    required this.onFavoriteTap,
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
              child: _DishOpenContainer(
                dish: dish,
                borderRadius: appRadius.medium,
                tappable: false,
                closedBuilder: (context, openContainer) => DishCard(
                  dish: dish,
                  isFavorite: isFavorite(dish),
                  showBorder: false,
                  onDetailsTap: openContainer,
                  onFavoriteTap: () => onFavoriteTap(dish),
                ),
              ),
            ),
          )
        else
          ...dishes.map(
            (dish) => Padding(
              padding: EdgeInsets.only(bottom: appSpace.small),
              child: _DishOpenContainer(
                dish: dish,
                borderRadius: appRadius.extraSmall,
                tappable: false,
                closedBuilder: (context, openContainer) => GestureDetector(
                  onTap: openContainer,
                  child: SideCard(dish: dish, showBorder: false),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DishOpenContainer extends StatefulWidget {
  final Dish dish;
  final double borderRadius;
  final bool tappable;
  final Widget Function(BuildContext context, VoidCallback openContainer)
  closedBuilder;

  const _DishOpenContainer({
    required this.dish,
    required this.borderRadius,
    required this.tappable,
    required this.closedBuilder,
  });

  @override
  State<_DishOpenContainer> createState() => _DishOpenContainerState();
}

class _DishOpenContainerState extends State<_DishOpenContainer> {
  static const _transitionDuration = Duration(milliseconds: 300);
  bool _isOpen = false;

  void _openWithEnsureVisible(VoidCallback openContainer) {
    _isOpen = true;
    openContainer();
    Future.delayed(_transitionDuration, () {
      if (!mounted || !_isOpen) return;
      _ensureCardVisible();
    });
  }

  void _ensureCardVisible() {
    final scrollableBox = Scrollable.maybeOf(
      context,
    )?.context.findRenderObject();
    final itemBox = context.findRenderObject();
    if (scrollableBox is! RenderBox || itemBox is! RenderBox) return;

    final topLeft = itemBox.localToGlobal(Offset.zero, ancestor: scrollableBox);
    final itemTop = topLeft.dy;
    final itemBottom = itemTop + itemBox.size.height;
    final viewportHeight = scrollableBox.size.height;

    if (itemTop < 0) {
      Scrollable.ensureVisible(
        context,
        duration: Duration.zero,
        alignment: 0.0,
      );
    } else if (itemBottom > viewportHeight) {
      Scrollable.ensureVisible(
        context,
        duration: Duration.zero,
        alignment: 1.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;

    return OpenContainer<void>(
      tappable: widget.tappable,
      useRootNavigator: true,
      transitionType: ContainerTransitionType.fade,
      transitionDuration: _transitionDuration,
      closedColor: appColor.background,
      openColor: appColor.backgroundDark,
      middleColor: appColor.backgroundDark,
      closedElevation: 0,
      openElevation: 0,
      closedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        side: BorderSide(color: appColor.border, width: 2),
      ),
      onClosed: (_) => _isOpen = false,
      openBuilder: (context, _) => ChangeNotifierProvider(
        create: (context) => DishDetailViewModel(
          dish: widget.dish,
          dishRepository: context.read<DishRepository>(),
        ),
        builder: (context, _) => DishDetailScreen(
          viewModel: context.read<DishDetailViewModel>(),
        ),
      ),
      closedBuilder: (context, openContainer) => widget.closedBuilder(
        context,
        () => _openWithEnsureVisible(openContainer),
      ),
    );
  }
}
