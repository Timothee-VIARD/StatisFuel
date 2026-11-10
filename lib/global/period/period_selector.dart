import 'package:flutter/material.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/theme/accent_color.dart';

/// Compact segmented control in the same family as the app navigation bar
/// (see `CustomNavigationBar`): same light pill, but the selected period is a
/// flat light blue tint instead of a raised white tab, so that it reads as a
/// filter of the page content rather than as navigation.
class PeriodSelector extends StatelessWidget {
  final Period selected;
  final ValueChanged<Period> onChanged;

  const PeriodSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final periods = Period.values;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        children: [
          for (var i = 0; i < periods.length; i++) ...[
            if (i > 0)
              SizedBox(
                height: 10,
                child: VerticalDivider(
                  width: 1,
                  thickness: 1,
                  // Hidden next to the selected item, like the navigation bar.
                  color: periods[i] == selected || periods[i - 1] == selected
                      ? Colors.transparent
                      : colorScheme.primary.withValues(alpha: 0.2),
                ),
              ),
            Expanded(
              child: _PeriodItem(
                label: periods[i].label,
                isSelected: periods[i] == selected,
                onTap: () => onChanged(periods[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PeriodItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Same blue as the charts (lighter in dark mode, where the theme primary
    // color is almost white).
    final accent = accentColorOf(context);

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: isSelected ? 0.12 : 0),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? accent
                  : colorScheme.onSurface.withValues(alpha: 0.65),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              fontFamily: 'Roboto',
            ),
          ),
        ),
      ),
    );
  }
}
