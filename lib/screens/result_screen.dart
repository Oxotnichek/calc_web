import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../main.dart';
import '../widgets/responsive_body.dart';

class ResultScreen extends StatelessWidget {
  final String title;
  final String expression;
  final String? successText;
  final String? errorText;
  final String backPath;

  const ResultScreen({
    super.key,
    required this.title,
    required this.expression,
    required this.successText,
    required this.errorText,
    required this.backPath,
  });

  @override
  Widget build(BuildContext context) {
    final isError = errorText != null;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(backPath),
        ),
        actions: [
          IconButton(
            tooltip: 'Сменить тему',
            onPressed: () => themeController.toggle(),
            icon: Icon(
              themeController.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              size: 64,
              color: isError ? scheme.error : scheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              expression,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              isError ? errorText! : successText!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: isError ? scheme.error : scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => context.go(backPath),
                child: const Text('Назад к форме'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => context.go('/'),
                child: const Text('На главную'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
