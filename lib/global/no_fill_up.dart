import 'package:flutter/material.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Tells why a page is empty, with an optional [action].
class NoFillUp extends StatelessWidget {
  final String message;
  final Widget? action;

  const NoFillUp({super.key, required this.message, this.action});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppConfig.spacing * 2,
        children: [
          Icon(Icons.local_gas_station, size: 64, color: Colors.grey[400]),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
          if (action != null) action!,
        ],
      ),
    );
  }
}
