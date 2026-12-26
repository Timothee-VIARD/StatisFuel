import 'package:flutter/material.dart';
import 'package:statisfuel/collections/collections.dart';
import 'package:statisfuel/global/card.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_form.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/date.dart';

/// A fill-up of the history; a tap opens it in the form.
class ConsumptionCard extends StatelessWidget {
  final Consumption consumption;
  final Future<bool> Function(Consumption consumption) onSave;
  final void Function(int id) onDelete;

  const ConsumptionCard({
    super.key,
    required this.consumption,
    required this.onSave,
    required this.onDelete,
  });

  static const _unknown = '—';

  static String _format(double? value, String pattern, String unit) =>
      value == null
          ? _unknown
          : AppFormats.withUnit(AppFormats.number(pattern).format(value), unit);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showFillUpForm(
        context,
        initial: consumption,
        onSave: onSave,
        onDelete: () => onDelete(consumption.id),
      ),
      child: TVCard(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppConfig.spacing * 1.5,
          children: [
            if (!consumption.isComplete()) const _IncompleteBanner(),
            _buildHeader(context),
            _buildMainValues(),
            _buildDetails(context),
          ],
        ),
      ),
    );
  }

  /// Date and place, with the consumption: the value to compare in the list.
  Widget _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final place = consumption.location?.shortTitle ?? '';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppConfig.spacing,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppConfig.spacing / 2,
            children: [
              Text(
                consumption.date.toFormattedString(),
                style: textTheme.displayMedium,
              ),
              _IconText(
                icon: Icons.location_on_outlined,
                text: place.isEmpty ? t.global.forms.notSpecified : place,
              ),
            ],
          ),
        ),
        // Its consumption is counted with the next full tank.
        if (consumption.isPartial)
          _IconText(
            icon: Icons.hourglass_bottom,
            text: t.consumption.partial,
          )
        else
          Text(
            _format(
              consumption.litersPer100km,
              '0.00',
              t.unit.litersPer100km,
            ),
            style: textTheme.displayMedium
                ?.copyWith(color: accentColorOf(context)),
          ),
      ],
    );
  }

  Widget _buildMainValues() {
    return FillUpValues([
      (
        Icons.payments_outlined,
        t.consumption.totalPrice,
        _format(consumption.totalPrice, '#,##0.00', AppFormats.price),
      ),
      (
        Icons.local_gas_station_outlined,
        t.consumption.volume,
        _format(consumption.liters, '0.00', t.unit.volume),
      ),
      (
        Icons.route_outlined,
        t.consumption.distance,
        _format(consumption.distance, '#,##0.#', t.unit.distance),
      ),
    ]);
  }

  /// On two lines when the screen is too narrow.
  Widget _buildDetails(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: AppConfig.spacing * 2,
      runSpacing: AppConfig.spacing / 2,
      children: [
        _IconText(
          icon: Icons.sell_outlined,
          semanticLabel: t.dashboard.literPrice,
          text: _format(
            consumption.pricePerLiter,
            '0.00#',
            AppFormats.pricePerLiter,
          ),
        ),
        _IconText(
          icon: Icons.directions_car_outlined,
          semanticLabel: t.consumption.mileage,
          text: _format(consumption.mileage, '#,##0', t.unit.distance),
        ),
      ],
    );
  }
}

/// Main values side by side: icon, label and value.
class FillUpValues extends StatelessWidget {
  final List<(IconData, String, String)> values;

  const FillUpValues(this.values, {super.key});

  @override
  Widget build(BuildContext context) {
    final accent = accentColorOf(context);
    return Container(
      padding: const EdgeInsets.all(AppConfig.padding),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        spacing: AppConfig.spacing,
        children: [
          for (final (icon, label, value) in values)
            Expanded(
              child: Column(
                spacing: AppConfig.spacing / 4,
                children: [
                  Icon(icon, size: 20, color: accent),
                  // Shrink on narrow screens or with a large system font.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label, style: _mutedStyle(context)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

TextStyle _mutedStyle(BuildContext context) => TextStyle(
      fontSize: 12,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
    );

/// Secondary information, with its icon.
class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  /// Meaning of the icon, when the text alone is ambiguous.
  final String? semanticLabel;

  const _IconText({required this.icon, required this.text, this.semanticLabel});

  @override
  Widget build(BuildContext context) {
    final style = _mutedStyle(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppConfig.spacing / 2,
      children: [
        Icon(icon, size: 16, color: style.color, semanticLabel: semanticLabel),
        Flexible(
          child: Text(
            text,
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Same style as the information card of the dashboard.
class _IncompleteBanner extends StatelessWidget {
  const _IncompleteBanner();

  @override
  Widget build(BuildContext context) {
    final alert = Theme.of(context).brightness == Brightness.dark
        ? AppColorsDark.alert
        : AppColorsLight.alert;
    return Container(
      padding: const EdgeInsets.all(AppConfig.padding),
      decoration: BoxDecoration(
        color: alert.withValues(alpha: 0.15),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        spacing: AppConfig.spacing,
        children: [
          Icon(Icons.warning_rounded, size: 18, color: alert),
          Expanded(
            child: Text(
              t.consumption.incomplete,
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),
        ],
      ),
    );
  }
}
