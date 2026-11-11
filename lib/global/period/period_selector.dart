import 'package:flutter/material.dart';
import 'package:statisfuel/global/period/period.dart';
import 'package:statisfuel/global/pill_selector.dart';

/// Period filter (3 mois / 6 mois / 1 an / Tout) used by the statistics page
/// and the dashboard edit mode.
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
    return PillSelector<Period>(
      values: Period.values,
      selected: selected,
      labelOf: (period) => period.label,
      onChanged: onChanged,
    );
  }
}
