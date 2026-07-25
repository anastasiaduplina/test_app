import 'package:flutter/material.dart';
import 'package:test_app/test_app.dart' as native;

import '../widgets/number_field.dart';
import '../widgets/op_button.dart';
import '../widgets/result_display.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _aController = TextEditingController(text: '');
  final _bController = TextEditingController(text: '');

  int? _numericResult;
  String? _formattedResult;
  String? _error;

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        backgroundColor: cs.primaryContainer,
        title: Text(
          'Калькулятор',
          style: TextStyle(
            color: cs.onPrimaryContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Введите числа',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: NumberField(controller: _aController, label: 'A'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: NumberField(controller: _bController, label: 'B'),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text(
                'Выберите операцию',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OpButton(
                    label: '+',
                    color: cs.primary,
                    onTap: () => _compute('add'),
                  ),
                  const SizedBox(width: 12),
                  OpButton(
                    label: '−',
                    color: cs.secondary,
                    onTap: () => _compute('sub'),
                  ),
                  const SizedBox(width: 12),
                  OpButton(
                    label: '×',
                    color: cs.tertiary,
                    onTap: () => _compute('mul'),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: ResultDisplay(
                  error: _error,
                  numericResult: _numericResult,
                  formattedResult: _formattedResult,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _compute(String op) {
    final int? a = int.tryParse(_aController.text);
    final int? b = int.tryParse(_bController.text);

    if (a == null || b == null) {
      setState(() {
        _error = 'Введите корректные целые числа.';
        _numericResult = null;
        _formattedResult = null;
      });
      return;
    }

    try {
      final int result = native.calculate(a, b, op);
      final String formatted = native.getFormattedResult(a, b, op, result);
      setState(() {
        _numericResult = result;
        _formattedResult = formatted;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = 'Ошибка вычисления: $e';
        _numericResult = null;
        _formattedResult = null;
      });
    }
  }
}
