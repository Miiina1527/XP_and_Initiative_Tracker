import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ConditionsEditor extends StatefulWidget {
  const ConditionsEditor({
    super.key,
    required this.conditions,
    required this.onChanged,
    this.enabled = true,
  });

  final Map<String, int> conditions;
  final Future<void> Function(Map<String, int>) onChanged;
  final bool enabled;

  @override
  State<ConditionsEditor> createState() => _ConditionsEditorState();
}

class _ConditionsEditorState extends State<ConditionsEditor> {
  bool _busy = false;

  Future<void> _save(Map<String, int> conditions) async {
    setState(() => _busy = true);
    try {
      await widget.onChanged(conditions);
    } catch (error, stack) {
      debugPrint('Failed to save conditions: $error\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${'error'.tr()}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _add() async {
    final result = await showDialog<(String, int)>(
      context: context,
      builder: (context) => const _ConditionDialog(),
    );
    if (!mounted || result == null) return;
    await _save({...widget.conditions, result.$1: result.$2});
  }

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        children: [
          for (final entry in widget.conditions.entries)
            InputChip(
              label: Text('${entry.key}: ${entry.value}'),
              onDeleted: _busy || !widget.enabled
                  ? null
                  : () => _save(Map.of(widget.conditions)..remove(entry.key)),
            ),
          ActionChip(
            avatar: const Icon(Icons.add, size: 18),
            label: Text('conditions'.tr()),
            onPressed: _busy || !widget.enabled ? null : _add,
          ),
        ],
      );
}

class _ConditionDialog extends StatefulWidget {
  const _ConditionDialog();

  @override
  State<_ConditionDialog> createState() => _ConditionDialogState();
}

class _ConditionDialogState extends State<_ConditionDialog> {
  final name = TextEditingController();
  final rounds = TextEditingController(text: '1');
  final form = GlobalKey<FormState>();

  @override
  void dispose() {
    name.dispose();
    rounds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text('conditions'.tr()),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: name,
                decoration: InputDecoration(labelText: 'name'.tr()),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'invalid_value'.tr()
                    : null,
              ),
              TextFormField(
                controller: rounds,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'rounds'.tr()),
                validator: (value) {
                  final count = int.tryParse(value ?? '');
                  return count == null || count < 1
                      ? 'invalid_value'.tr()
                      : null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                Navigator.pop(
                    context, (name.text.trim(), int.parse(rounds.text)));
              }
            },
            child: Text('add'.tr()),
          ),
        ],
      );
}
