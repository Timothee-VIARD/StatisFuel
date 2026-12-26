import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_calculator.dart';
import 'package:statisfuel/global/location_field.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/charts/chart_config.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/date.dart';
import 'package:statisfuel/utils/insets.dart';

/// Opens the form to edit [initial], or to create a fill-up (null).
///
/// The form stays open when [onSave] returns false: nothing typed is lost.
/// [onDelete] is called once the form is closed.
Future<void> showFillUpForm(
  BuildContext context, {
  Consumption? initial,
  required Future<bool> Function(Consumption consumption) onSave,
  VoidCallback? onDelete,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    // Dragging the sheet would skip the confirmation before losing changes.
    enableDrag: false,
    builder: (_) => FillUpForm(
      initial: initial,
      onSave: onSave,
      onDelete: onDelete,
    ),
  );
}

class FillUpForm extends StatefulWidget {
  final Consumption? initial;
  final Future<bool> Function(Consumption consumption) onSave;
  final VoidCallback? onDelete;

  const FillUpForm({
    super.key,
    this.initial,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<FillUpForm> createState() => _FillUpFormState();
}

class _FillUpFormState extends State<FillUpForm> {
  final _locationKey = GlobalKey<LocationFieldState>();
  late final _calculator = FillUpCalculator(widget.initial);
  late final Map<FillUpField, TextEditingController> _controllers = {
    for (final field in FillUpField.values)
      field: TextEditingController(text: formatNumber(_calculator[field])),
  };
  late DateTime _date = widget.initial?.date ?? DateTime.now();
  late Location? _location = widget.initial?.location;
  late bool _isPartial = widget.initial?.isPartial ?? false;

  /// Every fill-up, to find the previous mileage and partial fill-ups.
  List<Consumption> _history = const [];

  /// Something was typed: closing asks for a confirmation.
  bool _hasChanges = false;
  bool _isSaving = false;
  bool _hasSaveError = false;

  bool get _isNew => widget.initial == null;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _loadHistory() async {
    try {
      final history = await GetIt.I<ConsumptionRepository>().getConsumptions();
      if (mounted) {
        setState(() {
          _history = history;
          _updatePreviousMileage();
        });
      }
    } catch (error, stackTrace) {
      // Only a help for the user: the form works without it.
      Logger().w(
        'Unable to read the previous mileage',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _updatePreviousMileage() {
    _calculator.previousMileage = previousMileageOf(
      _history,
      _date,
      excludedId: widget.initial?.id,
    );
    // An existing fill-up is only completed when the user edits it.
    if (_isNew) {
      _calculator.refreshTrip();
      _showComputedValues();
    }
  }

  void _onNumberChanged(FillUpField field, String text) {
    setState(() {
      _hasChanges = true;
      _calculator.edit(field, parseNumber(text));
      _showComputedValues(except: field);
    });
  }

  /// Copies the values changed by the calculator into the fields.
  void _showComputedValues({FillUpField? except}) {
    for (final MapEntry(key: field, value: controller)
        in _controllers.entries) {
      if (field != except &&
          parseNumber(controller.text) != _calculator[field]) {
        controller.text = formatNumber(_calculator[field]);
      }
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final first = DateTime(2000);
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: _date.isBefore(first) ? _date : first,
      lastDate: _date.isAfter(now) ? _date : now,
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      _hasChanges = true;
      // The time is kept, to order the fill-ups of a same day.
      _date = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _date.hour,
        _date.minute,
        _date.second,
      );
      _updatePreviousMileage();
    });
  }

  /// Fill-up with the values of the form.
  Consumption _build() {
    final consumption = Consumption(
      date: _date,
      totalPrice: _calculator[FillUpField.totalPrice],
      pricePerLiter: _calculator[FillUpField.pricePerLiter],
      liters: _calculator[FillUpField.liters],
      distance: _calculator[FillUpField.distance],
      mileage: _calculator[FillUpField.mileage],
      location: _location,
      isPartial: _isPartial,
    );
    if (widget.initial case final initial?) {
      consumption.id = initial.id;
    }
    return consumption;
  }

  Future<void> _save() async {
    setState(() {
      _isSaving = true;
      _hasSaveError = false;
    });
    // The typed address may still be searched: its position is worth a few
    // seconds, but never blocks the form.
    await _locationKey.currentState
        ?.complete()
        .timeout(const Duration(seconds: 5), onTimeout: () {});
    if (!mounted) {
      return;
    }
    final isSaved = await widget.onSave(_build());
    if (!mounted) {
      return;
    }
    if (isSaved) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _isSaving = false;
        _hasSaveError = true;
      });
    }
  }

  Future<void> _delete() async {
    final confirmed = await _confirm(
      t.consumption.form.deleteConfirm(date: _date.toFormattedString()),
      t.global.delete,
    );
    if (confirmed && mounted) {
      Navigator.of(context).pop();
      widget.onDelete?.call();
    }
  }

  Future<void> _confirmClose() async {
    // The form closes by itself once saved.
    if (_isSaving) {
      return;
    }
    final confirmed = await _confirm(
      t.consumption.form.discardConfirm,
      t.consumption.form.discard,
    );
    if (confirmed && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<bool> _confirm(String question, String action) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.global.confirm),
        content: Text(question),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.global.forms.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    const side = AppConfig.padding * 3;
    return PopScope(
      canPop: !_hasChanges && !_isSaving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _confirmClose();
        }
      },
      child: Padding(
        // Keeps the form above the keyboard.
        padding:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                side,
                AppConfig.padding * 2,
                AppConfig.padding * 1.5,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _isNew
                          ? t.consumption.form.newTitle
                          : t.consumption.form.editTitle,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(fontSize: 20),
                    ),
                  ),
                  IconButton(
                    tooltip: t.consumption.form.close,
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: side,
                  vertical: AppConfig.padding,
                ),
                child: _buildFields(context),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                side,
                AppConfig.padding,
                side,
                bottomSpaceOf(context, AppConfig.padding * 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppConfig.spacing,
                children: [
                  if (_hasSaveError)
                    Text(
                      t.consumption.form.saveError,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                    ),
                  _buildActions(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFields(BuildContext context) {
    final previousMileage = _calculator.previousMileage;
    final fillUp = _build();
    final partials = partialsBefore(fillUp, _history);
    fillUp.setRatios(partials);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppConfig.spacing * 1.5,
      children: [
        TextFormField(
          // Rebuilt to show the new date.
          key: ValueKey(_date),
          initialValue: _date.toFormattedString(),
          readOnly: true,
          onTap: _pickDate,
          decoration: InputDecoration(
            labelText: t.consumption.date,
            prefixIcon: const Icon(Icons.calendar_today, size: 20),
          ),
        ),
        _sectionTitle(context, t.consumption.form.fuel),
        _pair(
          _numberField(
            FillUpField.totalPrice,
            t.consumption.totalPrice,
            AppFormats.price,
          ),
          _numberField(
            FillUpField.liters,
            t.consumption.volume,
            t.unit.volume,
          ),
        ),
        _numberField(
          FillUpField.pricePerLiter,
          t.dashboard.literPrice,
          AppFormats.pricePerLiter,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            t.consumption.partial,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          subtitle: Text(
            t.consumption.form.partialHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          value: _isPartial,
          onChanged: (value) => setState(() {
            _hasChanges = true;
            _isPartial = value;
          }),
        ),
        _sectionTitle(context, t.consumption.form.trip),
        _pair(
          _numberField(
            FillUpField.distance,
            t.consumption.distance,
            t.unit.distance,
          ),
          _numberField(
            FillUpField.mileage,
            t.consumption.mileage,
            t.unit.distance,
            isLast: true,
          ),
        ),
        if (previousMileage != null)
          Text(
            t.consumption.form.previousMileage(
              value: ChartMetric.distance.format(previousMileage),
            ),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        _sectionTitle(context, t.consumption.place.label),
        LocationField(
          key: _locationKey,
          initialValue: widget.initial?.location,
          locateOnStart: _isNew,
          onChanged: (location) => _location = location,
          onEdited: () => setState(() => _hasChanges = true),
        ),
        _Summary(fillUp: fillUp, hasPartials: partials.isNotEmpty),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.only(top: AppConfig.padding / 2),
        child: Text(text, style: Theme.of(context).textTheme.displaySmall),
      );

  Widget _pair(Widget first, Widget second) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppConfig.spacing * 1.5,
        children: [Expanded(child: first), Expanded(child: second)],
      );

  Widget _numberField(
    FillUpField field,
    String label,
    String unit, {
    bool isLast = false,
  }) {
    return TextField(
      key: ValueKey(field),
      controller: _controllers[field],
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: isLast ? TextInputAction.done : TextInputAction.next,
      inputFormatters: [_numberFormatter],
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      onChanged: (text) => _onNumberChanged(field, text),
      decoration: InputDecoration(
        labelText: label,
        suffixText: unit,
        helperText:
            _calculator.isComputed(field) ? t.consumption.form.computed : null,
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    // A new fill-up needs at least one value.
    final canSave = !_isSaving && !(_isNew && _calculator.isEmpty);
    return Row(
      spacing: AppConfig.spacing * 1.5,
      children: [
        if (widget.onDelete != null)
          OutlinedButton.icon(
            onPressed: _isSaving ? null : _delete,
            style: OutlinedButton.styleFrom(
              foregroundColor: error,
              side: BorderSide(color: error.withValues(alpha: 0.5)),
              minimumSize: const Size(0, 48),
            ),
            icon: const Icon(Icons.delete_outline, size: 20),
            label: Text(t.global.delete),
          ),
        Expanded(
          child: FilledButton(
            onPressed: canSave ? _save : null,
            style: FilledButton.styleFrom(
              backgroundColor: accentColorOf(context),
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              minimumSize: const Size(0, 48),
            ),
            child: _isSaving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(t.statistics.chart.save),
          ),
        ),
      ],
    );
  }
}

/// Digits with at most one decimal separator, comma or point.
final _numberFormatter = TextInputFormatter.withFunction(
  (previous, next) =>
      RegExp(r'^\d*[.,]?\d*$').hasMatch(next.text) ? next : previous,
);

/// Consumption and cost of the fill-up, updated while typing. Hidden until
/// they are known; a partial fill-up tells when they will be.
class _Summary extends StatelessWidget {
  final Consumption fillUp;

  /// Partial fill-ups are counted with this one.
  final bool hasPartials;

  const _Summary({required this.fillUp, required this.hasPartials});

  @override
  Widget build(BuildContext context) {
    final values = [
      if (fillUp.litersPer100km case final value? when value > 0)
        (Icons.speed, ChartMetric.litersPer100km.format(value)),
      if (fillUp.costPerKm case final value? when value > 0)
        (Icons.payments_outlined, ChartMetric.costPerKm.format(value)),
    ];
    final note = fillUp.isPartial
        ? t.consumption.form.partialPending
        : hasPartials
            ? t.consumption.form.partialIncluded
            : null;
    if (values.isEmpty && !fillUp.isPartial) {
      return const SizedBox.shrink();
    }
    final accent = accentColorOf(context);
    return Container(
      padding: const EdgeInsets.all(AppConfig.padding * 1.5),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
      child: Column(
        spacing: AppConfig.spacing,
        children: [
          if (values.isNotEmpty)
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: AppConfig.spacing * 2,
              runSpacing: AppConfig.spacing,
              children: [
                for (final (icon, text) in values)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppConfig.spacing,
                    children: [
                      Icon(icon, size: 20, color: accent),
                      Text(
                        text,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ],
                  ),
              ],
            ),
          if (note != null)
            Text(
              note,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}
