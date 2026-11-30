import 'package:cached_network_image/cached_network_image.dart';
import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:eatupb/ui/core/ui/dish_card.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteDishCard extends StatelessWidget {
  final FavoriteDish dish;
  final String? availableTodayMensa;
  final VoidCallback onTap;
  final VoidCallback onUnfavorite;

  const FavoriteDishCard({
    super.key,
    required this.dish,
    this.availableTodayMensa,
    required this.onTap,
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

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appColor.background,
          borderRadius: BorderRadius.circular(appRadius.medium),
          border: Border.all(color: appColor.border, width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  flex: 4,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (dish.imageUrl.isNotEmpty)
                        CachedNetworkImage(
                          imageUrl: dish.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => ColoredBox(
                            color: appColor.backgroundDark,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: appColor.primary,
                                strokeWidth: 2,
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) =>
                              _ImagePlaceholder(appColor: appColor),
                        )
                      else
                        _ImagePlaceholder(appColor: appColor),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                appColor.backgroundDark.withValues(alpha: 0.85),
                              ],
                              stops: const [0.45, 1.0],
                            ),
                          ),
                        ),
                      ),
                      if (dish.tags.isNotEmpty)
                        Positioned(
                          bottom: appSpace.small,
                          left: appSpace.small,
                          right: appSpace.small,
                          child: Wrap(
                            spacing: appSpace.extraSmall,
                            runSpacing: appSpace.extraSmall,
                            children: dish.tags
                                .take(2)
                                .map((tag) => DishTagChip(tag: tag))
                                .toList(),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: EdgeInsets.all(appSpace.medium),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          dish.name,
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: appText.titleSmall!.copyWith(
                            color: appColor.text,
                            fontWeight: .bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: appSpace.extraSmall),
                        Text(
                          '${dish.studentPrice.toStringAsFixed(2).replaceAll('.', ',')} €',
                          style: appText.labelLarge!.copyWith(
                            color: appColor.primary,
                            fontWeight: .bold,
                          ),
                        ),
                        const Spacer(),
                        _AvailabilityBadge(
                          dish: dish,
                          availableTodayMensa: availableTodayMensa,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: appSpace.extraSmall,
              right: appSpace.extraSmall,
              child: FavoriteButton(
                isFavorite: true,
                onTap: onUnfavorite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  final AppColorToken appColor;

  const _ImagePlaceholder({required this.appColor});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: appColor.backgroundLight,
      child: Center(
        child: Icon(Icons.restaurant, color: appColor.primary, size: 32),
      ),
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  final FavoriteDish dish;
  final String? availableTodayMensa;

  const _AvailabilityBadge({
    required this.dish,
    required this.availableTodayMensa,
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

    if (availableTodayMensa != null) {
      return Container(
        padding: EdgeInsets.all(appSpace.small),
        decoration: BoxDecoration(
          color: appColor.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(appRadius.small),
          border: Border.all(color: appColor.primary.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.check_circle, color: appColor.primary, size: 14),
            SizedBox(width: appSpace.extraSmall),
            Expanded(
              child: Text(
                'Heute in $availableTodayMensa',
                style: appText.labelSmall!.copyWith(
                  color: appColor.primary,
                  fontWeight: .w600,
                ),
                maxLines: 2,
                overflow: .ellipsis,
              ),
            ),
          ],
        ),
      );
    }

    final date = dish.lastSeen;
    final dateToken =
        '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';

    return Container(
      padding: EdgeInsets.all(appSpace.small),
      decoration: BoxDecoration(
        color: appColor.backgroundDark.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(appRadius.small),
      ),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Icon(Icons.history, color: appColor.textMuted, size: 14),
          SizedBox(width: appSpace.extraSmall),
          Expanded(
            child: Text(
              '${dish.mensa.displayName}\n$dateToken',
              style: appText.labelSmall!.copyWith(
                color: appColor.textMuted,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: .ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
