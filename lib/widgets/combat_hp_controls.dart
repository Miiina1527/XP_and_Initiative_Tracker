import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CombatHpControls extends StatefulWidget {
  const CombatHpControls({
    super.key,
    required this.onAdjust,
    this.enabled = true,
  });

  final Future<void> Function(int delta) onAdjust;
  final bool enabled;

  @override
  State<CombatHpControls> createState() => _CombatHpControlsState();
}

class _CombatHpControlsState extends State<CombatHpControls> {
  bool _busy = false;

  Future<void> _adjust(bool healing) async {
    final amount = await showDialog<int>(
      context: context,
      builder: (context) => _AmountDialog(healing: healing),
    );
    if (!mounted || amount == null) return;
    setState(() => _busy = true);
    try {
      await widget.onAdjust(healing ? amount : -amount);
    } catch (error, stack) {
      debugPrint('Failed to update HP: $error\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${'error'.tr()}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        children: [
          OutlinedButton(
            onPressed: widget.enabled && !_busy ? () => _adjust(false) : null,
            child: const Text('-HP'),
          ),
          OutlinedButton(
            onPressed: widget.enabled && !_busy ? () => _adjust(true) : null,
            child: const Text('+HP'),
          ),
        ],
      );
}

class _AmountDialog extends StatefulWidget {
  const _AmountDialog({required this.healing});

  final bool healing;

  @override
  State<_AmountDialog> createState() => _AmountDialogState();
}

class _AmountDialogState extends State<_AmountDialog> {
  final _form = GlobalKey<FormState>();
  final _amount = TextEditingController();

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text((widget.healing ? 'heal' : 'deal_damage').tr()),
        content: Form(
          key: _form,
          child: TextFormField(
            controller: _amount,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'hp_amount'.tr()),
            validator: (value) {
              final amount = int.tryParse(value ?? '');
              return amount == null || amount <= 0
                  ? 'invalid_value'.tr()
                  : null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              if (_form.currentState!.validate()) {
                Navigator.pop(context, int.parse(_amount.text));
              }
            },
            child: Text('apply'.tr()),
          ),
        ],
      );
}
