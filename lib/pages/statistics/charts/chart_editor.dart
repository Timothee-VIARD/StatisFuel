import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/pill_selector.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

import 'chart_config.dart';
import 'chart_helpers.dart';
import 'stat_chart.dart';

/// Maximum number of data series in a chart, to keep it readable.
const int _maxSeries = 4;

const List<int?> _movingAverages = [null, 3, 5, 10];

/// Opens the chart editor in a bottom sheet: creates a chart, or edits
/// [initial]. Returns the chart to save, or null when cancelled.
Future<ChartConfig?> showChartEditor(
  BuildContext context, {
  ChartConfig? initial,
  required List<Consumption> data,
  DateTime? from,
  DateTime? to,
}) {
  return showModalBottomSheet<ChartConfig>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => ChartEditor(
      initial: initial,
      data: data,
      from: from,
      to: to,
    ),
  );
}

class ChartEditor extends StatefulWidget {
  final ChartConfig? initial;

  /// Fill-ups and period used by the live preview.
  final List<Consumption> data;
  final DateTime? from;
  final DateTime? to;

  const ChartEditor({
    super.key,
    this.initial,
    required this.data,
    this.from,
    this.to,
  });

  @override
  State<ChartEditor> createState() => _ChartEditorState();
}

class _ChartEditorState extends State<ChartEditor> {
  late ChartConfig _config;
  late final TextEditingController _titleController;

  bool get _isNew => widget.initial == null;

  @override
  void initState() {
    super.initState();
    _config = widget.initial ??
        ChartConfig(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          title: '',
          kind: ChartKind.line,
          series: const [ChartSeries(metric: ChartMetric.pricePerLiter)],
        );
    _titleController = TextEditingController(text: _config.title)
      ..addListener(
        () => setState(
          () => _config = _config.copyWith(title: _titleController.text),
        ),
      );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  /// Keeps only the combinations that make sense: bar charts are monthly,
  /// and the moving average only applies to per fill-up lines.
  ChartConfig _normalize(ChartConfig config) {
    final isBar = config.kind == ChartKind.bar;
    return config.copyWith(
      yFromZero: isBar ? false : config.yFromZero,
      series: [
        for (final series in config.series)
          () {
            final allowed = _aggregationsFor(series.metric, config.kind);
            final aggregation = allowed.contains(series.aggregation)
                ? series.aggregation
                : allowed.first;
            return series.copyWith(
              aggregation: aggregation,
              movingAverage: aggregation.isMonthly ? () => null : null,
              style: isBar ? SeriesStyle.main : null,
            );
          }(),
      ],
    );
  }

  List<ChartAggregation> _aggregationsFor(ChartMetric metric, ChartKind kind) {
    final aggregations = metric.aggregations;
    if (kind == ChartKind.line) {
      return aggregations;
    }
    // Bars are monthly: totals first, they read best as bars.
    return aggregations.where((a) => a.isMonthly).toList()
      ..sort((a, b) => a == ChartAggregation.monthlySum ? -1 : 1);
  }

  void _update(ChartConfig config) =>
      setState(() => _config = _normalize(config));

  void _updateSeries(int index, ChartSeries series) {
    final list = [..._config.series];
    list[index] = series;
    _update(_config.copyWith(series: list));
  }

  void _addSeries() {
    final usedColors = _config.series.map((s) => s.colorIndex).toSet();
    final color = List.generate(ChartStyle.paletteSize, (i) => i)
        .firstWhere((i) => !usedColors.contains(i), orElse: () => 0);
    _update(
      _config.copyWith(
        series: [
          ..._config.series,
          ChartSeries(metric: ChartMetric.litersPer100km, colorIndex: color),
        ],
      ),
    );
  }

  void _removeSeries(int index) {
    _update(
      _config.copyWith(series: [..._config.series]..removeAt(index)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _config.title.trim().isNotEmpty;

    return Padding(
      // Keeps the form above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConfig.padding * 3,
              ),
              child: Text(
                _isNew
                    ? t.statistics.chart.newTitle
                    : t.statistics.chart.editTitle,
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppConfig.padding * 3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppConfig.spacing * 2,
                  children: [
                    _SectionLabel(t.statistics.chart.preview),
                    StatChart(
                      config: _config.copyWith(
                        title: canSave
                            ? _config.title
                            : t.statistics.chart.titleHint,
                      ),
                      data: widget.data,
                      from: widget.from,
                      to: widget.to,
                    ),
                    _SectionLabel(t.statistics.chart.title),
                    TextField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: t.statistics.chart.titleHint,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    _SectionLabel(t.statistics.chart.type),
                    PillSelector<ChartKind>(
                      values: ChartKind.values,
                      selected: _config.kind,
                      labelOf: (kind) => kind.label,
                      onChanged: (kind) =>
                          _update(_config.copyWith(kind: kind)),
                    ),
                    _SectionLabel(t.statistics.chart.data),
                    for (var i = 0; i < _config.series.length; i++)
                      _SeriesEditor(
                        // Rebuilt when the series changes, so that the
                        // dropdowns show the normalized values.
                        key: ValueKey(
                          '$i-${_config.kind}-'
                          '${_config.series[i].toJson()}',
                        ),
                        series: _config.series[i],
                        kind: _config.kind,
                        aggregations: _aggregationsFor(
                          _config.series[i].metric,
                          _config.kind,
                        ),
                        onChanged: (series) => _updateSeries(i, series),
                        onRemove: _config.series.length > 1
                            ? () => _removeSeries(i)
                            : null,
                      ),
                    if (_config.series.length < _maxSeries)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: _addSeries,
                          style: TextButton.styleFrom(
                            foregroundColor: accentColorOf(context),
                          ),
                          icon: const Icon(Icons.add),
                          label: Text(t.statistics.chart.addSeries),
                        ),
                      ),
                    _SectionLabel(t.statistics.chart.options),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.statistics.chart.averageLine),
                      value: _config.showAverageLine,
                      onChanged: (value) => _update(
                        _config.copyWith(showAverageLine: value),
                      ),
                    ),
                    if (_config.kind == ChartKind.line)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(t.statistics.chart.yFromZero),
                        value: _config.yFromZero,
                        onChanged: (value) =>
                            _update(_config.copyWith(yFromZero: value)),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConfig.padding * 3,
                0,
                AppConfig.padding * 3,
                AppConfig.padding * 2,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: AppConfig.spacing,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(t.global.forms.cancel),
                  ),
                  FilledButton(
                    onPressed: canSave
                        ? () => Navigator.of(context).pop(
                              _config.copyWith(title: _config.title.trim()),
                            )
                        : null,
                    child: Text(t.statistics.chart.save),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppConfig.spacing),
      child: Text(text, style: Theme.of(context).textTheme.displaySmall),
    );
  }
}

/// Settings of one data series: metric, grouping, moving average, style
/// and color.
class _SeriesEditor extends StatelessWidget {
  final ChartSeries series;
  final ChartKind kind;
  final List<ChartAggregation> aggregations;
  final ValueChanged<ChartSeries> onChanged;
  final VoidCallback? onRemove;

  const _SeriesEditor({
    super.key,
    required this.series,
    required this.kind,
    required this.aggregations,
    required this.onChanged,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final isLine = kind == ChartKind.line;

    return Container(
      padding: const EdgeInsets.all(AppConfig.padding * 1.5),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(color: style.border),
      ),
      child: Column(
        spacing: AppConfig.spacing * 1.5,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: AppConfig.spacing,
            children: [
              for (var i = 0; i < ChartStyle.paletteSize; i++)
                _ColorDot(
                  color: style.seriesColor(i),
                  isSelected: series.colorIndex == i,
                  onTap: () => onChanged(series.copyWith(colorIndex: i)),
                ),
              const Spacer(),
              if (onRemove != null)
                IconButton(
                  tooltip: t.statistics.chart.removeSeries,
                  visualDensity: VisualDensity.compact,
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete_outline),
                ),
            ],
          ),
          _Dropdown<ChartMetric>(
            label: t.statistics.chart.metric,
            value: series.metric,
            values: ChartMetric.values,
            labelOf: (metric) => metric.label,
            onChanged: (metric) => onChanged(series.copyWith(metric: metric)),
          ),
          _Dropdown<ChartAggregation>(
            label: t.statistics.chart.aggregation,
            value: series.aggregation,
            values: aggregations,
            labelOf: (aggregation) => aggregation.label,
            onChanged: (aggregation) =>
                onChanged(series.copyWith(aggregation: aggregation)),
          ),
          if (isLine && !series.aggregation.isMonthly)
            _Dropdown<int?>(
              label: t.statistics.chart.movingAverage,
              value: series.movingAverage,
              values: _movingAverages,
              labelOf: (count) => count == null
                  ? t.statistics.chart.movingAverageNone
                  : t.statistics.chart.movingAverageCount(count: count),
              onChanged: (count) =>
                  onChanged(series.copyWith(movingAverage: () => count)),
            ),
          if (isLine)
            PillSelector<SeriesStyle>(
              values: SeriesStyle.values,
              selected: series.style,
              labelOf: (style) => style.label,
              onChanged: (style) => onChanged(series.copyWith(style: style)),
            ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(t.statistics.chart.trend),
            value: series.showTrend,
            onChanged: (value) => onChanged(series.copyWith(showTrend: value)),
          ),
        ],
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<T> values;
  final String Function(T value) labelOf;
  final ValueChanged<T> onChanged;

  const _Dropdown({
    required this.label,
    required this.value,
    required this.values,
    required this.labelOf,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      items: [
        for (final item in values)
          DropdownMenuItem<T>(value: item, child: Text(labelOf(item))),
      ],
      onChanged: (selected) {
        if (selected != null || null is T) {
          onChanged(selected as T);
        }
      },
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ColorDot({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: t.statistics.chart.color,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 26,
          height: 26,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? color : Colors.transparent,
              width: 2,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
