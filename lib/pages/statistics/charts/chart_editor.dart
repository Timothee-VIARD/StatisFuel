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

  /// Optional axis names: empty means automatic name.
  late final TextEditingController _leftAxisController;
  late final TextEditingController _rightAxisController;

  bool get _isNew => widget.initial == null;

  @override
  void initState() {
    super.initState();
    _config = widget.initial ??
        ChartConfig(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          title: '',
          series: const [ChartSeries(metric: ChartMetric.pricePerLiter)],
        );
    _titleController = TextEditingController(text: _config.title)
      ..addListener(
        () => setState(
          () => _config = _config.copyWith(title: _titleController.text),
        ),
      );
    _leftAxisController = TextEditingController(text: _config.leftAxisName)
      ..addListener(
        () => setState(
          () => _config = _config.copyWith(
            leftAxisName: () => _orNull(_leftAxisController.text),
          ),
        ),
      );
    _rightAxisController = TextEditingController(text: _config.rightAxisName)
      ..addListener(
        () => setState(
          () => _config = _config.copyWith(
            rightAxisName: () => _orNull(_rightAxisController.text),
          ),
        ),
      );
  }

  static String? _orNull(String text) =>
      text.trim().isEmpty ? null : text.trim();

  @override
  void dispose() {
    _titleController.dispose();
    _leftAxisController.dispose();
    _rightAxisController.dispose();
    super.dispose();
  }

  /// Keeps only the combinations that make sense:
  /// - bars are monthly, and the moving average only applies to per fill-up
  ///   lines;
  /// - the first series defines the main axis; a series with another unit
  ///   is always on the separate scale (right axis), and only one other unit
  ///   is possible (a third scale would be unreadable).
  ChartConfig _normalize(ChartConfig config) {
    final mainUnit = config.series.first.metric.unit;
    final rightUnit = config.series
        .skip(1)
        .map((series) => series.metric.unit)
        .where((unit) => unit != mainUnit)
        .firstOrNull;

    return config.copyWith(
      series: [
        for (var i = 0; i < config.series.length; i++)
          () {
            var series = config.series[i];
            final unit = series.metric.unit;
            if (unit != mainUnit && unit != rightUnit) {
              // Third unit: replaced by a metric of the right axis unit.
              series = series.copyWith(
                metric: ChartMetric.values.firstWhere(
                  (metric) => metric.unit == rightUnit,
                ),
              );
            }
            final allowed = _aggregationsFor(series.metric, series.kind);
            final aggregation = allowed.contains(series.aggregation)
                ? series.aggregation
                : allowed.first;
            final isMain = series.metric.unit == mainUnit;
            return series.copyWith(
              aggregation: aggregation,
              movingAverage: aggregation.isMonthly ? () => null : null,
              separateScale: i == 0
                  ? false
                  : !isMain ||
                      (series.separateScale && _canSeparate(config, i)),
            );
          }(),
      ],
    );
  }

  /// A series with the main unit can use the separate scale only if the
  /// right axis is not already used by another unit.
  bool _canSeparate(ChartConfig config, int index) {
    final mainUnit = config.series.first.metric.unit;
    return index > 0 &&
        config.series[index].metric.unit == mainUnit &&
        !config.series.skip(1).any((series) => series.metric.unit != mainUnit);
  }

  /// Metrics offered for the series [index]: at most two units in a chart.
  List<ChartMetric> _metricsFor(ChartConfig config, int index) {
    final otherUnits = {
      for (var i = 0; i < config.series.length; i++)
        if (i != index) config.series[i].metric.unit,
    };
    if (otherUnits.length < 2) {
      return ChartMetric.values;
    }
    return [
      for (final metric in ChartMetric.values)
        if (otherUnits.contains(metric.unit)) metric,
    ];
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
                    _SectionLabel(t.statistics.chart.data),
                    for (var i = 0; i < _config.series.length; i++)
                      _SeriesEditor(
                        // Rebuilt when the series changes, so that the
                        // dropdowns show the normalized values.
                        key: ValueKey('$i-${_config.series[i].toJson()}'),
                        series: _config.series[i],
                        isFirst: i == 0,
                        metrics: _metricsFor(_config, i),
                        aggregationsOf: (metric) => _aggregationsFor(
                          metric,
                          _config.series[i].kind,
                        ),
                        scaleForced: i > 0 &&
                            _config.series[i].metric.unit !=
                                _config.series.first.metric.unit,
                        canSeparate: _canSeparate(_config, i),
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
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.statistics.chart.yFromZero),
                      value: _config.yFromZero,
                      onChanged: (value) =>
                          _update(_config.copyWith(yFromZero: value)),
                    ),
                    // Optional: the automatic name is shown as a hint.
                    _AxisNameField(
                      controller: _leftAxisController,
                      label: t.statistics.chart.leftAxisName,
                      automaticName: _config.series.first.metric.axisName,
                    ),
                    if (_config.series
                            .skip(1)
                            .where((series) => series.separateScale)
                            .firstOrNull
                        case final rightSeries?)
                      _AxisNameField(
                        controller: _rightAxisController,
                        label: t.statistics.chart.rightAxisName,
                        automaticName: rightSeries.metric.axisName,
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

class _AxisNameField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String automaticName;

  const _AxisNameField({
    required this.controller,
    required this.label,
    required this.automaticName,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(
        labelText: label,
        hintText: automaticName,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        helperText: t.statistics.chart.axisNameHelper,
        border: const OutlineInputBorder(),
        isDense: true,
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

/// Settings of one data series: type, metric, grouping, moving average,
/// style, color, trend and scale.
class _SeriesEditor extends StatelessWidget {
  final ChartSeries series;

  /// The first series defines the main axis: no separate scale.
  final bool isFirst;
  final List<ChartMetric> metrics;

  /// Groupings offered for a metric, the most natural one first.
  final List<ChartAggregation> Function(ChartMetric metric) aggregationsOf;

  /// The unit differs from the first series: always on the right axis.
  final bool scaleForced;
  final bool canSeparate;
  final ValueChanged<ChartSeries> onChanged;
  final VoidCallback? onRemove;

  const _SeriesEditor({
    super.key,
    required this.series,
    required this.isFirst,
    required this.metrics,
    required this.aggregationsOf,
    required this.scaleForced,
    required this.canSeparate,
    required this.onChanged,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final style = ChartStyle.of(context);
    final isLine = series.kind == ChartKind.line;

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
          PillSelector<ChartKind>(
            values: ChartKind.values,
            selected: series.kind,
            labelOf: (kind) => kind.label,
            onChanged: (kind) => onChanged(series.copyWith(kind: kind)),
          ),
          _Dropdown<ChartMetric>(
            label: t.statistics.chart.metric,
            value: series.metric,
            values: metrics,
            labelOf: (metric) => metric.label,
            // A new metric starts with its most natural grouping (e.g. the
            // monthly total for amounts).
            onChanged: (metric) => onChanged(
              series.copyWith(
                metric: metric,
                aggregation: aggregationsOf(metric).first,
              ),
            ),
          ),
          _Dropdown<ChartAggregation>(
            label: t.statistics.chart.aggregation,
            value: series.aggregation,
            values: aggregationsOf(series.metric),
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
          if (!isFirst)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(t.statistics.chart.separateScale),
              subtitle: scaleForced
                  ? Text(t.statistics.chart.separateScaleForced)
                  : null,
              value: series.separateScale,
              onChanged: scaleForced || !canSeparate
                  ? null
                  : (value) => onChanged(series.copyWith(separateScale: value)),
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
