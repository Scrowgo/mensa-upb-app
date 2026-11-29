import 'package:eatupb/core/enums.dart';
import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class MensaSelector extends StatelessWidget {
  final Mensa selectedMensa;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const MensaSelector({
    super.key,
    required this.selectedMensa,
    required this.onPrevious,
    required this.onNext,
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

    return Container(
      padding: .all(appSpace.large),
      decoration: BoxDecoration(
        color: appColor.backgroundDark.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(appRadius.large),
        border: Border.all(color: appColor.border),
        boxShadow: [
          BoxShadow(
            color: appColor.backgroundDark.withValues(alpha: 0.6),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          _NavArrowButton(icon: Icons.chevron_left, onTap: onPrevious),
          Expanded(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  'AUSGEWÄHLTE MENSA',
                  style: appText.labelSmall!.copyWith(
                    fontSize: 10,
                    fontWeight: .bold,
                    color: appColor.textMuted,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  selectedMensa.displayName,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: appText.titleSmall!.copyWith(
                    color: appColor.text,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
          ),
          _NavArrowButton(icon: Icons.chevron_right, onTap: onNext),
        ],
      ),
    );
  }
}

class _NavArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NavArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final AppColorToken appColor = Theme.of(
      context,
    ).extension<AppColorToken>()!;
    final AppRadiusToken appRadius = Theme.of(
      context,
    ).extension<AppRadiusToken>()!;

    return Material(
      color: appColor.backgroundLight,
      borderRadius: .circular(appRadius.small),
      child: InkWell(
        onTap: onTap,
        borderRadius: .circular(appRadius.small),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: appColor.primary, size: 24),
        ),
      ),
    );
  }
}
