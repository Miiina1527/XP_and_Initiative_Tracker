import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DaggerheartCombatDetails extends StatelessWidget {
  const DaggerheartCombatDetails({
    super.key,
    required this.source,
  });

  final Map<String, dynamic> source;

  String _value(String key) => source[key]?.toString() ?? '';

  @override
  Widget build(BuildContext context) {
    final attack = _value('attack');
    final attackBonus = _value('atk');
    final range = _value('range');
    final damage = _value('damage');
    final features = source['feature'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (attack.isNotEmpty || attackBonus.isNotEmpty)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.flash_on),
            title: Text(
              '${'attack'.tr()}: ${[
                attack,
                if (attackBonus.isNotEmpty) attackBonus,
              ].join(' ')}',
            ),
            subtitle: Text([
              if (range.isNotEmpty) range,
              if (damage.isNotEmpty) damage,
            ].join(' · ')),
          ),
        if (features is List && features.isNotEmpty)
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('dh_features'.tr()),
            children: [
              for (final value in features)
                if (value is Map)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(value['name']?.toString() ?? ''),
                    subtitle: Text(value['text']?.toString() ?? ''),
                  ),
            ],
          ),
      ],
    );
  }
}
