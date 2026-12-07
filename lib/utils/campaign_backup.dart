import 'dart:convert';
import 'dart:typed_data';

import 'package:hive/hive.dart';

import '../models/campaign.dart';
import '../models/jugador.dart';
import '../models/monster.dart';

class CampaignBackup {
  static const _version = 1;
  static const _globalBoxes = {
    'campaigns': 'dynamic',
    'jugadores': 'player',
    'enemigos_plantilla': 'player',
    'custom_monsters': 'monster',
    'fondos': 'dynamic',
    'settings': 'dynamic',
    'configuracion': 'dynamic',
  };

  static Map<String, String> get _boxes => {
        ..._globalBoxes,
        for (var slot = 0; slot < 4; slot++) ...{
          'jugadores_slot_$slot': 'player',
          'enemigos_plantilla_slot_$slot': 'player',
          'custom_monsters_slot_$slot': 'monster',
          'fondos_slot_$slot': 'dynamic',
          'daggerheart_slot_$slot': 'dynamic',
          'daggerheart_monsters_slot_$slot': 'dynamic',
        },
      };

  Future<Box<dynamic>> _open(String name, String kind) async {
    switch (kind) {
      case 'player':
        return Hive.openBox<Jugador>(name);
      case 'monster':
        return Hive.openBox<Monster>(name);
      default:
        return Hive.openBox<dynamic>(name);
    }
  }

  Future<String> exportJson() async {
    final boxes = <String, Object>{};
    for (final entry in _boxes.entries) {
      if (!Hive.isBoxOpen(entry.key) && !await Hive.boxExists(entry.key)) {
        boxes[entry.key] = <Object>[];
        continue;
      }
      final box = await _open(entry.key, entry.value);
      boxes[entry.key] = [
        for (final key in box.keys) [_encode(key), _encode(box.get(key))],
      ];
    }
    return jsonEncode({'version': _version, 'boxes': boxes});
  }

  Map<String, Map<dynamic, dynamic>> validate(String json) {
    final root = jsonDecode(json);
    if (root is! Map || root['version'] != _version || root['boxes'] is! Map) {
      throw const FormatException('Unsupported backup format or version.');
    }
    final rawBoxes = root['boxes'] as Map;
    if (rawBoxes.length != _boxes.length ||
        !_boxes.keys.every(rawBoxes.containsKey)) {
      throw const FormatException('Backup has missing or unknown boxes.');
    }
    final result = <String, Map<dynamic, dynamic>>{};
    for (final spec in _boxes.entries) {
      final entries = rawBoxes[spec.key];
      if (entries is! List) throw const FormatException('Invalid box entries.');
      final values = <dynamic, dynamic>{};
      for (final entry in entries) {
        if (entry is! List || entry.length != 2) {
          throw const FormatException('Invalid box entry.');
        }
        final key = _decode(entry[0]);
        final value = _decode(entry[1]);
        if ((key is! String && key is! int) ||
            (key is int && (key < 0 || key > 0xffffffff))) {
          throw const FormatException('Invalid Hive key.');
        }
        if (values.containsKey(key)) {
          throw const FormatException('Duplicate Hive key.');
        }
        if ((spec.value == 'player' && value is! Jugador) ||
            (spec.value == 'monster' && value is! Monster)) {
          throw const FormatException('Invalid value for typed box.');
        }
        values[key] = value;
      }
      result[spec.key] = values;
    }
    final slots = result['campaigns']!['slots'];
    if (slots != null &&
        (slots is! List ||
            slots.length != 4 ||
            slots.any((value) => value != null && value is! Campaign))) {
      throw const FormatException('Invalid campaign slots.');
    }
    if (slots is List) {
      for (var index = 0; index < slots.length; index++) {
        final campaign = slots[index];
        if (campaign is Campaign && campaign.slot != index) {
          throw const FormatException(
              'Campaign slot does not match its position.');
        }
      }
    }
    return result;
  }

  Future<void> restore(String json) async {
    final restored = validate(json);
    final open = <String, Box<dynamic>>{};
    final previous = <String, Map<dynamic, dynamic>>{};
    for (final spec in _boxes.entries) {
      final box = await _open(spec.key, spec.value);
      open[spec.key] = box;
      previous[spec.key] = {
        for (final key in box.keys) key: _decode(_encode(box.get(key))),
      };
    }
    try {
      for (final spec in _boxes.entries) {
        await _replace(open[spec.key]!, restored[spec.key]!);
      }
    } catch (error, stack) {
      try {
        for (final spec in _boxes.entries) {
          await _replace(open[spec.key]!, previous[spec.key]!);
        }
      } catch (rollbackError, rollbackStack) {
        Error.throwWithStackTrace(
          StateError(
              'Backup restore failed: $error. Rollback failed: $rollbackError\n$rollbackStack'),
          stack,
        );
      }
      Error.throwWithStackTrace(error, stack);
    }
  }

  Future<void> _replace(Box<dynamic> box, Map<dynamic, dynamic> values) async {
    await box.clear();
    for (final entry in values.entries) {
      await box.put(entry.key, entry.value);
    }
  }

  Object? _encode(Object? value) {
    if (value == null || value is bool || value is String || value is num) {
      return value;
    }
    if (value is Uint8List) {
      return {'type': 'bytes', 'value': base64Encode(value)};
    }
    if (value is DateTime) {
      return {'type': 'date', 'value': value.toIso8601String()};
    }
    if (value is List) return value.map(_encode).toList();
    if (value is Map) {
      return {
        'type': 'map',
        'value': [
          for (final entry in value.entries)
            [_encode(entry.key), _encode(entry.value)]
        ],
      };
    }
    if (value is Campaign) {
      return {
        'type': 'campaign',
        'value': _encode({
          'slot': value.slot,
          'name': value.name,
          'system': value.system,
          'createdAt': value.createdAt,
        })
      };
    }
    if (value is Jugador) {
      return {
        'type': 'player',
        'value': _encode({
          'nombre': value.nombre,
          'hp': value.hp,
          'maxHp': value.maxHp,
          'ac': value.ac,
          'nivel': value.nivel,
          'esEnemigo': value.esEnemigo,
          'accionesClase': value.accionesClase,
          'accionesHeroicas': value.accionesHeroicas,
          'danoHecho': value.danoHecho,
          'xp': value.xp,
          'died': value.died,
          'accionesClaseAcumuladas': value.accionesClaseAcumuladas,
          'accionesHeroicasAcumuladas': value.accionesHeroicasAcumuladas,
          'gainedxp': value.gainedxp,
          'iniciativa': value.iniciativa,
          'xpAcumulada': value.xpAcumulada,
          'att': value.att,
          'movs': value.movs,
          'condiciones': value.condiciones,
          'monsterData': value.monsterData,
        })
      };
    }
    if (value is Monster) {
      return {
        'type': 'monster',
        'value': _encode({
          'name': value.name,
          'hp': value.hp,
          'ac': value.ac,
          'nivel': value.nivel,
          'xp': value.xp,
          'initiative': value.initiative,
          'att': value.att,
          'movs': value.movs,
          'type': value.type,
          'srd': value.srd,
        })
      };
    }
    throw FormatException('Unsupported Hive value: ${value.runtimeType}');
  }

  Object? _decode(Object? value) {
    if (value == null || value is bool || value is String || value is num) {
      return value;
    }
    if (value is List) return value.map(_decode).toList();
    if (value is! Map ||
        value.length != 2 ||
        value['type'] is! String ||
        !value.containsKey('value')) {
      throw const FormatException('Invalid encoded value.');
    }
    switch (value['type']) {
      case 'bytes':
        return base64Decode(value['value'] as String);
      case 'date':
        return DateTime.parse(value['value'] as String);
      case 'map':
        final result = <dynamic, dynamic>{};
        for (final pair in value['value'] as List) {
          if (pair is! List || pair.length != 2) {
            throw const FormatException('Invalid map entry.');
          }
          final key = _decode(pair[0]);
          if (result.containsKey(key)) {
            throw const FormatException('Duplicate map key.');
          }
          result[key] = _decode(pair[1]);
        }
        return result;
      case 'campaign':
        final fields = _decode(value['value']) as Map;
        return Campaign(
          slot: fields['slot'] as int,
          name: fields['name'] as String,
          system: fields['system'] as String,
          createdAt: fields['createdAt'] as DateTime,
        );
      case 'player':
        final fields = _decode(value['value']) as Map;
        final rawMonsterData = fields['monsterData'] as Map?;
        final monsterData = rawMonsterData == null
            ? null
            : Map<String, dynamic>.from(rawMonsterData);
        final monsterSrd = monsterData?['srd'];
        if (monsterSrd != null) {
          MonsterStats.fromMap(monsterSrd as Map);
        }
        return Jugador(
          nombre: fields['nombre'] as String,
          hp: fields['hp'] as int,
          maxHp: fields['maxHp'] as int,
          ac: fields['ac'] as int,
          nivel: fields['nivel'] as int,
          esEnemigo: fields['esEnemigo'] as bool,
          accionesClase: fields['accionesClase'] as int,
          accionesHeroicas: fields['accionesHeroicas'] as int,
          danoHecho: fields['danoHecho'] as int,
          xp: fields['xp'] as int,
          died: fields['died'] as bool,
          accionesClaseAcumuladas: fields['accionesClaseAcumuladas'] as int,
          accionesHeroicasAcumuladas:
              fields['accionesHeroicasAcumuladas'] as int,
          gainedxp: fields['gainedxp'] as int,
          iniciativa: fields['iniciativa'] as int,
          xpAcumulada: fields['xpAcumulada'] as int,
          att: fields['att'] as String?,
          movs: fields['movs'] as String?,
          condiciones: fields['condiciones'] == null
              ? {}
              : Map<String, int>.from(fields['condiciones'] as Map),
          monsterData: monsterData,
        );
      case 'monster':
        final fields = _decode(value['value']) as Map;
        final srd = (fields['srd'] as Map?)?.cast<String, dynamic>();
        if (srd != null) MonsterStats.fromMap(srd);
        return Monster(
          name: fields['name'] as String,
          hp: fields['hp'] as int,
          ac: fields['ac'] as int,
          nivel: fields['nivel'] as int,
          xp: fields['xp'] as int,
          initiative: fields['initiative'] as int,
          att: fields['att'] as String?,
          movs: fields['movs'] as String?,
          type: fields['type'] as String,
          srd: srd,
        );
      default:
        throw const FormatException('Unknown encoded type.');
    }
  }
}
