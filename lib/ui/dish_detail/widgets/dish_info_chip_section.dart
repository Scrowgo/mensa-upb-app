import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class DishInfoChipSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const DishInfoChipSection({
    super.key,
    required this.title,
    required this.items,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: appText.labelSmall!.copyWith(
            fontWeight: FontWeight.bold,
            color: appColor.textMuted,
            letterSpacing: 2,
          ),
        ),
        SizedBox(height: appSpace.small),
        Wrap(
          spacing: appSpace.small,
          runSpacing: appSpace.small,
          children: items.map((item) {
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: appSpace.medium,
                vertical: appSpace.extraSmall,
              ),
              decoration: BoxDecoration(
                color: appColor.background,
                borderRadius: BorderRadius.circular(appRadius.extraSmall),
                border: Border.all(color: appColor.borderMuted),
              ),
              child: Text(
                item,
                style: appText.bodySmall!.copyWith(color: appColor.textMuted),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
