import 'package:flutter/material.dart';
import 'result_card.dart';

class ResultDisplay extends StatelessWidget {

  final String? error;
  final int? numericResult;
  final String? formattedResult;

  const ResultDisplay({
    super.key,
    required this.error,
    required this.numericResult,
    required this.formattedResult,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    if (error != null) {
      return ResultCard(
        key: const ValueKey('error'),
        color: cs.errorContainer,
        child: Text(
          error!,
          style: TextStyle(color: cs.onErrorContainer, fontSize: 15),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (numericResult == null) {
      return ResultCard(
        key: const ValueKey('empty'),
        color: cs.surfaceContainerHighest,
        child: Text(
          'Результат появится здесь',
          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 15),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ResultCard(
      key: const ValueKey('result'),
      color: cs.primaryContainer,
      child: Column(
        children: [
          Text(
            'Числовой результат',
            style: theme.textTheme.labelMedium?.copyWith(
              color: cs.onPrimaryContainer.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '$numericResult',
            style: theme.textTheme.displaySmall?.copyWith(
              color: cs.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(height: 24),
          Text(
            'Форматированный вывод',
            style: theme.textTheme.labelMedium?.copyWith(
              color: cs.onPrimaryContainer.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            formattedResult ?? '',
            style: theme.textTheme.titleLarge?.copyWith(
              color: cs.onPrimaryContainer,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}
