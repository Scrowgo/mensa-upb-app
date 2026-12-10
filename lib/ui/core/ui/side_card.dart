import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:eatupb/domain/models.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';

class SideCard extends StatelessWidget {
  final Dish dish;
  final bool showBorder;

  const SideCard({super.key, required this.dish, this.showBorder = true});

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

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(appRadius.extraSmall),
        color: appColor.background,
      ),
      foregroundDecoration: showBorder
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(appRadius.extraSmall),
              border: Border.all(color: appColor.border, width: 2),
            )
          : null,
      child: Padding(
        padding: EdgeInsets.all(appSpace.medium),
        child: Row(
          children: [
            ConstrainedBox(
              constraints: .loose(.square(40)),
              child: AspectRatio(
                aspectRatio: 1 / 1,
                child: ClipRRect(
                  borderRadius: .all(.circular(appRadius.extraSmall)),
                  child: CachedNetworkImage(
                    imageUrl: dish.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Container(color: appColor.backgroundLight),
                    errorWidget: (context, url, error) => Container(
                      color: appColor.backgroundLight,
                      child: Icon(
                        Icons.restaurant,
                        color: appColor.primary,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: appSpace.medium),
            Expanded(
              child: Text(
                dish.name,
                maxLines: 2,
                overflow: .ellipsis,
                style: appText.bodyMedium,
              ),
            ),
            SizedBox(width: appSpace.medium),
            Text(
              '${dish.studentPrice.toStringAsFixed(2).replaceAll('.', ',')} €',
              style: appText.labelLarge!.copyWith(
                color: appColor.primary,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
