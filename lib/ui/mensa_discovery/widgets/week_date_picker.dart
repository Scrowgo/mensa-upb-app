import 'package:eatupb/ui/core/theme/tokens.dart';
import 'package:material_ui/material_ui.dart';

class WeekDatePicker extends StatelessWidget {
  final List<DateTime> weekDays;
  final int selectedDayIndex;
  final ValueChanged<int> onDaySelected;

  const WeekDatePicker({
    super.key,
    required this.weekDays,
    required this.selectedDayIndex,
    required this.onDaySelected,
  });

  static const _weekdayLabels = ['MO', 'DI', 'MI', 'DO', 'FR', 'SA', 'SO'];

  String _formatDayLabel(DateTime date) => _weekdayLabels[date.weekday - 1];

  String _formatDateLabel(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}';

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
      height: 60,
      decoration: BoxDecoration(
        color: appColor.backgroundDark,
        border: Border(bottom: BorderSide(color: appColor.borderMuted)),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: appSpace.large),
        itemCount: weekDays.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedDayIndex;
          final date = weekDays[index];
          final textColor = isSelected ? appColor.primary : appColor.textMuted;

          return InkWell(
            onTap: () => onDaySelected(index),
            child: Container(
              width: 70,
              margin: EdgeInsets.only(right: appSpace.large),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? appColor.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    _formatDayLabel(date),
                    style: appText.labelSmall!.copyWith(
                      color: textColor,
                      fontWeight: .bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatDateLabel(date),
                    style: appText.titleMedium!.copyWith(
                      color: textColor,
                      fontWeight: .bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
