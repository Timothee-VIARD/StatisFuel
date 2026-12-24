import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/statistics/stations/stations.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

enum _Failure { offline, server }

/// Map with a pin for each station. When it cannot be loaded, a message and a
/// retry button are displayed instead.
class StationMap extends StatefulWidget {
  /// The most used first, not empty.
  final List<Station> stations;

  /// The map can be moved and zoomed, and its pins selected.
  final bool isInteractive;

  /// On the map: on a station, or null elsewhere (always when the map is not
  /// interactive).
  final ValueChanged<Station?> onTap;
  final Station? selected;

  /// Replaces the download of the tiles in the tests.
  final TileProvider Function()? tileProvider;

  const StationMap({
    super.key,
    required this.stations,
    required this.onTap,
    this.isInteractive = false,
    this.selected,
    this.tileProvider,
  });

  @override
  State<StationMap> createState() => _StationMapState();
}

class _StationMapState extends State<StationMap> {
  /// A very slow connection is handled as no connection.
  static const _timeout = Duration(seconds: 15);

  /// After a first error, time left to the saved tiles to be displayed.
  static const _savedTilesDelay = Duration(seconds: 1);

  /// Identifies the current map: a new one is built for each try.
  int _attempt = 0;

  /// New for each map: it would keep the camera of the previous one.
  MapController? _controller;
  late TileProvider _tileProvider;
  Timer? _timer;
  bool _hasTiles = false;
  bool _hasError = false;
  _Failure? _failure;

  /// The connection is often turned back on outside of the app.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (_failure != null) {
          _retry();
        }
      },
    );
    _start();
  }

  @override
  void didUpdateWidget(StationMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    List<Object> positions(StationMap map) =>
        [for (final station in map.stations) station.position];
    // The camera only fits the stations when the map is created.
    if (!listEquals(positions(oldWidget), positions(widget))) {
      _start();
    }
    final selected = widget.selected;
    if (selected != null && selected != oldWidget.selected) {
      // Its details make the map smaller: the pin must stay visible.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && (_failure == null || _hasTiles)) {
          final controller = _controller!;
          controller.move(selected.position, controller.camera.zoom);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller?.dispose();
    _lifecycle.dispose();
    super.dispose();
  }

  void _start() {
    _attempt++;
    _hasTiles = false;
    _hasError = false;
    _failure = null;
    // Still used by the previous map until the end of the frame.
    final previous = _controller;
    WidgetsBinding.instance.addPostFrameCallback((_) => previous?.dispose());
    _controller = MapController();
    // Disposed by the tile layer.
    _tileProvider = widget.tileProvider?.call() ?? NetworkTileProvider();
    _failAfter(_timeout, _Failure.offline);
  }

  void _failAfter(Duration delay, _Failure failure) {
    _timer?.cancel();
    _timer = Timer(delay, () => setState(() => _failure = failure));
  }

  void _retry() => setState(_start);

  /// The tiles can call back while the map is being built.
  void _update(int attempt, VoidCallback change) {
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        if (mounted && attempt == _attempt) {
          setState(change);
        }
      })
      ..ensureVisualUpdate();
  }

  void _onTileError(int attempt, _Failure failure) {
    if (attempt != _attempt || _hasError) {
      return;
    }
    _hasError = true;
    _failAfter(_savedTilesDelay, failure);
  }

  void _onTileLoaded(int attempt) {
    if (_hasTiles) {
      return;
    }
    _update(attempt, () {
      _hasTiles = true;
      if (!_hasError) {
        _timer?.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final failure = _failure;
    if (failure != null && !_hasTiles) {
      return _buildMessage(context, failure);
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        if (widget.isInteractive)
          _buildMap(context)
        else
          Semantics(
            button: true,
            label: t.statistics.stationsMap.open,
            excludeSemantics: true,
            onTap: () => widget.onTap(null),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => widget.onTap(null),
              child: IgnorePointer(child: _buildMap(context)),
            ),
          ),
        // Part of the map is displayed, from a previous visit.
        if (failure == _Failure.offline)
          Align(
            alignment: Alignment.topCenter,
            child: _buildOfflineBanner(context),
          ),
      ],
    );
  }

  Widget _buildMap(BuildContext context) {
    final attempt = _attempt;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tiles = TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      // Required by the servers of OpenStreetMap.
      userAgentPackageName: 'com.statisfuel.app',
      tileProvider: _tileProvider,
      evictErrorTileStrategy: EvictErrorTileStrategy.dispose,
      errorTileCallback: (_, error, __) => _onTileError(
        attempt,
        // Anything but an answer of the server, including the login page of
        // a public Wi-Fi.
        error is NetworkImageLoadException ? _Failure.server : _Failure.offline,
      ),
      tileBuilder: (_, child, tile) {
        if (tile.loadFinishedAt != null && !tile.loadError) {
          _onTileLoaded(attempt);
        }
        return child;
      },
    );
    return FlutterMap(
      key: ValueKey(attempt),
      mapController: _controller,
      options: MapOptions(
        backgroundColor: colorScheme.surfaceContainer,
        initialCameraFit: CameraFit.coordinates(
          coordinates: [
            for (final station in widget.stations) station.position,
          ],
          // The pins are above their position.
          padding: const EdgeInsets.fromLTRB(32, 56, 32, 24),
          maxZoom: 15,
        ),
        minZoom: 2,
        maxZoom: 19,
        interactionOptions: InteractionOptions(
          flags: widget.isInteractive
              ? InteractiveFlag.all & ~InteractiveFlag.rotate
              : InteractiveFlag.none,
        ),
        onTap: (_, __) => widget.onTap(null),
      ),
      children: [
        // The maps of OpenStreetMap are always light.
        if (isDark) darkModeTilesContainerBuilder(context, tiles) else tiles,
        MarkerLayer(
          markers: [
            // The selected station, then the most used ones, are on top.
            for (final station in [
              ...widget.stations.reversed
                  .where((station) => station != widget.selected),
              if (widget.selected case final selected?) selected,
            ])
              Marker(
                point: station.position,
                width: _Pin.width,
                height: _Pin.height,
                alignment: Alignment.topCenter,
                child: Semantics(
                  button: true,
                  label: '${station.address}, '
                      '${t.dashboard.fillUps} : ${station.fillUps.length}',
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => widget.onTap(station),
                    child: _Pin(
                      count: station.fillUps.length,
                      isSelected: station == widget.selected,
                    ),
                  ),
                ),
              ),
          ],
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Container(
            color: colorScheme.surface.withValues(alpha: 0.8),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            child: Text(
              // The address is required: there is no link to open it.
              widget.isInteractive
                  ? '© OpenStreetMap – openstreetmap.org/copyright'
                  : '© OpenStreetMap',
              style: TextStyle(fontSize: 10, color: colorScheme.onSurface),
            ),
          ),
        ),
      ],
    );
  }

  String _textOf(_Failure failure) => switch (failure) {
        _Failure.offline => t.statistics.stationsMap.offline,
        _Failure.server => t.statistics.stationsMap.unavailable,
      };

  Widget _buildMessage(BuildContext context, _Failure failure) {
    final colorScheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colorScheme.surfaceContainer,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConfig.padding * 2),
          child: Column(
            spacing: AppConfig.spacing,
            children: [
              Icon(
                failure == _Failure.offline
                    ? Icons.wifi_off
                    : Icons.cloud_off_outlined,
                size: 40,
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              Text(
                _textOf(failure),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              OutlinedButton.icon(
                onPressed: _retry,
                style: OutlinedButton.styleFrom(
                  foregroundColor: accentColorOf(context),
                ),
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(t.statistics.stationsMap.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOfflineBanner(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colorScheme.surface.withValues(alpha: 0.9),
      child: Row(
        spacing: AppConfig.spacing,
        children: [
          const SizedBox.shrink(),
          Icon(Icons.wifi_off, size: 18, color: colorScheme.onSurface),
          Expanded(
            child: Text(
              t.statistics.stationsMap.partiallyOffline,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          IconButton(
            tooltip: t.statistics.stationsMap.retry,
            onPressed: _retry,
            icon: const Icon(Icons.refresh, size: 20),
          ),
        ],
      ),
    );
  }
}

/// Pin with the number of fill-ups; its tip is at the bottom centre.
class _Pin extends StatelessWidget {
  static const double width = 48;
  static const double height = 44;

  final int count;
  final bool isSelected;

  const _Pin({required this.count, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? Theme.of(context).colorScheme.onSurface
        : accentColorOf(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: 0,
          left: 0,
          child: Icon(
            Icons.location_on,
            size: 48,
            color: color,
            shadows: const [Shadow(color: Colors.black45, blurRadius: 4)],
          ),
        ),
        // Over the hole of the icon.
        Positioned(
          top: 6,
          left: 12,
          child: Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Text(
              '$count',
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                fontSize: count < 100 ? 13 : 10,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Theme.of(context).colorScheme.surface
                    : Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
