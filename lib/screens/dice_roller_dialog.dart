import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DiceRollerDialog extends StatefulWidget {
  const DiceRollerDialog({super.key});

  @override
  State<DiceRollerDialog> createState() => _DiceRollerDialogState();
}

class _DiceRollerDialogState extends State<DiceRollerDialog> {
  static const _sides = [2, 3, 4, 6, 8, 12, 20];
  static const _maxCount = 100;
  final _form = GlobalKey<FormState>();
  final _random = Random();
  final _counts = {
    for (final sides in _sides) sides: TextEditingController(text: '0'),
  };
  String? _result;

  @override
  void dispose() {
    for (final controller in _counts.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _calculate({required bool average}) {
    if (!_form.currentState!.validate()) return;
    final counts = {
      for (final sides in _sides) sides: int.parse(_counts[sides]!.text.trim()),
    };
    if (average) {
      final total = counts.entries.fold<double>(
        0,
        (sum, entry) => sum + entry.value * (entry.key + 1) / 2,
      );
      final formatted = total == total.truncateToDouble()
          ? total.toInt().toString()
          : total.toString();
      setState(() => _result = '${'dice_calculate_average'.tr()}: $formatted');
      return;
    }

    var total = 0;
    final details = <String>[];
    for (final sides in _sides) {
      final rolls =
          List.generate(counts[sides]!, (_) => _random.nextInt(sides) + 1);
      if (rolls.isNotEmpty) {
        total += rolls.fold<int>(0, (sum, roll) => sum + roll);
        details.add('${rolls.length}d$sides: ${rolls.join(', ')}');
      }
    }
    setState(() => _result = [
          ...details,
          '${'dice_result_total'.tr()}: $total',
        ].join('\n'));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('dice_title'.tr()),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final sides in _sides)
                  TextFormField(
                    key: ValueKey('dice_count_$sides'),
                    controller: _counts[sides],
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: '${'dice_count_label'.tr()} d$sides',
                    ),
                    onChanged: (_) {
                      if (_result != null) setState(() => _result = null);
                    },
                    validator: (value) {
                      final count = int.tryParse(value?.trim() ?? '');
                      if (count == null || count < 0 || count > _maxCount) {
                        return '${'invalid_value'.tr()} (0-$_maxCount)';
                      }
                      return null;
                    },
                  ),
                if (_result != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(_result!),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('close'.tr()),
        ),
        TextButton(
          onPressed: () => _calculate(average: true),
          child: Text('dice_calculate_average'.tr()),
        ),
        ElevatedButton(
          onPressed: () => _calculate(average: false),
          child: Text('dice_roll'.tr()),
        ),
      ],
    );
  }
}
