import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../metrics/app_metrics.dart';

class EmptyResultWidget extends StatelessWidget {
  final String message;
  const EmptyResultWidget({super.key, this.message = 'Nenhum resultado encontrado.'});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppMetrics.paddingMedium),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, color: AppColors.error, size: 48),
          const SizedBox(height: AppMetrics.paddingSmall),
          Text(
            message,
            style: TextStyle(color: AppColors.text, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
