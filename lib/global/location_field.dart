import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:statisfuel/collections/location/location.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/utils/location.dart';

/// Address field: typed (its position is then searched), or found from the
/// current position.
class LocationField extends StatefulWidget {
  final Location? initialValue;

  /// Fills the field with the current position when it opens, if the user
  /// already allowed it.
  final bool locateOnStart;

  /// Called with every new value. A typed address is first given as is, so
  /// that it is never lost, then with its position once found.
  final ValueChanged<Location?> onChanged;

  /// Called when the user changes the field, unlike [locateOnStart].
  final VoidCallback? onEdited;

  const LocationField({
    super.key,
    this.initialValue,
    this.locateOnStart = false,
    required this.onChanged,
    this.onEdited,
  });

  @override
  State<LocationField> createState() => LocationFieldState();
}

class LocationFieldState extends State<LocationField> {
  late final _controller =
      TextEditingController(text: widget.initialValue?.title);
  final _focusNode = FocusNode();

  /// Search in progress.
  Future<void>? _search;
  String? _message;

  /// The typed address was not searched yet.
  bool _isPending = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        complete();
      }
    });
    if (widget.locateOnStart) {
      _locateIfAllowed();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Searches the typed address if needed, and waits for the end of the
  /// search in progress.
  Future<void> complete() async {
    if (_isPending) {
      _isPending = false;
      final address = _controller.text.trim();
      _start(
        () => LocationService.getLocationFromAddress(address),
        t.consumption.place.notFound,
      );
    }
    await _search;
  }

  void _start(Future<Location?> Function() find, String errorMessage) {
    setState(() {
      _message = null;
      _search = _run(find, errorMessage);
    });
  }

  Future<void> _run(
    Future<Location?> Function() find,
    String errorMessage,
  ) async {
    final text = _controller.text;
    Location? location;
    try {
      location = await find();
    } catch (error, stackTrace) {
      Logger().w('Location search', error: error, stackTrace: stackTrace);
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _search = null;
      // The user typed something else in the meantime: the result is ignored.
      if (_controller.text != text) {
        return;
      }
      if (location == null) {
        _message = errorMessage;
      } else {
        _controller.text = location.title;
        widget.onChanged(location);
      }
    });
  }

  void _onTyped(String text) {
    final address = text.trim();
    _isPending = address.isNotEmpty;
    if (_message != null) {
      setState(() => _message = null);
    }
    widget.onChanged(address.isEmpty ? null : Location.typed(address));
    widget.onEdited?.call();
  }

  void _locate() => _start(
        LocationService.getCurrentLocation,
        t.consumption.place.unavailable,
      );

  Future<bool> _isAllowed() async {
    try {
      return await LocationService.isAllowed();
    } catch (error, stackTrace) {
      Logger().w('Location permission', error: error, stackTrace: stackTrace);
      return false;
    }
  }

  Future<void> _locateIfAllowed() async {
    // The user may have started typing in the meantime.
    if (await _isAllowed() &&
        mounted &&
        _search == null &&
        _controller.text.isEmpty) {
      _locate();
    }
  }

  /// Explains why before Android asks for the permission.
  Future<void> _useCurrentPosition() async {
    if (!await _isAllowed()) {
      if (!mounted || !await _explain()) {
        return;
      }
    }
    if (!mounted) {
      return;
    }
    _isPending = false;
    widget.onEdited?.call();
    _locate();
  }

  Future<bool> _explain() async {
    final texts = t.consumption.place.permission;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.my_location),
        title: Text(texts.title),
        content: SingleChildScrollView(child: Text(texts.text)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(texts.refuse),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(texts.accept),
          ),
        ],
      ),
    );
    return accepted ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      textInputAction: TextInputAction.done,
      textCapitalization: TextCapitalization.words,
      onTapOutside: (_) => _focusNode.unfocus(),
      onChanged: _onTyped,
      decoration: InputDecoration(
        hintText: t.consumption.place.hint,
        helperText: _message,
        helperMaxLines: 2,
        prefixIcon: const Icon(Icons.location_on_outlined, size: 20),
        suffixIcon: _search != null
            ? const Padding(
                padding: EdgeInsets.all(14),
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            : IconButton(
                tooltip: t.consumption.place.utiliserMaPositionActuelle,
                onPressed: _useCurrentPosition,
                icon: const Icon(Icons.my_location, size: 20),
              ),
      ),
    );
  }
}
