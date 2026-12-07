import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/daggerheart_character.dart';
import '../models/daggerheart_monster_buffer.dart';
import '../providers/campaigns_provider.dart';
import '../utils/monster_repository.dart';
import '../widgets/daggerheart_combat_details.dart';
import 'daggerheart_reference_screen.dart';
import 'dice_roller_dialog.dart';

class DaggerheartCampaignScreen extends ConsumerStatefulWidget {
  final int campaignSlot;

  const DaggerheartCampaignScreen({super.key, required this.campaignSlot});

  @override
  ConsumerState<DaggerheartCampaignScreen> createState() =>
      _DaggerheartCampaignScreenState();
}

class _DaggerheartCampaignScreenState
    extends ConsumerState<DaggerheartCampaignScreen> {
  late final Future<List<Box<dynamic>>> _boxes = Future.wait([
    Hive.openBox('daggerheart_slot_${widget.campaignSlot}'),
    Hive.openBox('daggerheart_monsters_slot_${widget.campaignSlot}'),
  ]);

  @override
  Widget build(BuildContext context) {
    final campaign = ref.watch(campaignsProvider)[widget.campaignSlot];
    return FutureBuilder<List<Box<dynamic>>>(
      future: _boxes,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text(campaign?.name ?? 'campaign'.tr())),
            body: Center(child: Text('${'error'.tr()}: ${snapshot.error}')),
          );
        }
        if (!snapshot.hasData) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        final box = snapshot.data![0];
        final monsters = snapshot.data![1];
        return Scaffold(
          appBar: AppBar(title: Text(campaign?.name ?? 'campaign'.tr())),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _menu(context, 'data'.tr(), Icons.storage,
                      _DaggerheartDataScreen(box: box)),
                  _menu(context, 'encounter'.tr(), Icons.shield,
                      _DaggerheartEncounterScreen(box: box)),
                  _menu(context, 'actions'.tr(), Icons.flash_on,
                      _DaggerheartActionsScreen(box: box)),
                  _menu(context, 'monster_database'.tr(), Icons.pest_control,
                      _DaggerheartMonstersScreen(box: box, monsters: monsters)),
                  _menu(context, 'end_session'.tr(), Icons.flag,
                      _DaggerheartMilestoneScreen(box: box)),
                  _menu(context, 'player_details'.tr(), Icons.people,
                      _DaggerheartDataScreen(box: box, playersOnly: true)),
                  _menu(context, 'gm_screen'.tr(), Icons.menu_book,
                      const DaggerheartReferenceScreen()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _menu(BuildContext context, String label, IconData icon, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: SizedBox(
        width: 280,
        child: ElevatedButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          ),
          icon: Icon(icon),
          label: Text(label),
        ),
      ),
    );
  }
}

typedef _CharacterEntry = ({dynamic key, DaggerheartCharacter character});

List<_CharacterEntry> _characters(Box<dynamic> box) => [
      for (final key in box.keys)
        if (key != DaggerheartMonsterBuffer.storageKey)
          (
            key: key,
            character: DaggerheartCharacter.fromMap(box.get(key) as Map),
          ),
    ];

Future<bool> _save(
  BuildContext context,
  Future<void> Function() operation,
) async {
  try {
    await operation();
    return true;
  } catch (error, stack) {
    debugPrint('Daggerheart storage error: $error\n$stack');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${'error'.tr()}: $error')),
      );
    }
    return false;
  }
}

class _DaggerheartDataScreen extends StatelessWidget {
  final Box<dynamic> box;
  final bool playersOnly;

  const _DaggerheartDataScreen({required this.box, this.playersOnly = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text((playersOnly ? 'player_details' : 'player_data').tr()),
      ),
      floatingActionButton: playersOnly
          ? null
          : FloatingActionButton(
              tooltip: 'add_player_enemy'.tr(),
              onPressed: () => _editCharacter(context, box),
              child: const Icon(Icons.add),
            ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<dynamic> _, __) {
          final entries = _characters(box)
              .where((entry) => !playersOnly || !entry.character.isEnemy)
              .toList();
          if (entries.isEmpty) {
            return Center(child: Text('no_characters_yet'.tr()));
          }
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 80),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final character = entry.character;
              return Card(
                child: ListTile(
                  title: Text(character.name),
                  subtitle: Text(
                    '${character.isEnemy ? 'enemy'.tr() : 'player'.tr()} · '
                    '${'hp'.tr()}: ${character.hp}/${character.maxHp} · '
                    '${'difficulty'.tr()}: ${character.difficulty}\n'
                    '${'thresholds'.tr()}: ${character.thresholdDisplay} · '
                    '${'stress'.tr()}: ${character.stress}/${character.stressLimitDisplay} · '
                    '${'armor'.tr()}: ${character.armor}/${character.maxArmor} · '
                    '${'level'.tr()}: ${character.level}',
                  ),
                  isThreeLine: true,
                  onTap: playersOnly
                      ? null
                      : () => _editCharacter(context, box, entry: entry),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _DaggerheartMonstersScreen extends StatefulWidget {
  final Box<dynamic> box;
  final Box<dynamic> monsters;

  const _DaggerheartMonstersScreen({required this.box, required this.monsters});

  @override
  State<_DaggerheartMonstersScreen> createState() =>
      _DaggerheartMonstersScreenState();
}

class _DaggerheartMonstersScreenState
    extends State<_DaggerheartMonstersScreen> {
  String _query = '';
  bool _busy = false;
  late Future<List<_CharacterEntry>> _predefined = _loadAdversaries();

  Future<List<_CharacterEntry>> _loadAdversaries() async => [
        for (final source
            in await monsterRepository.load(MonsterCatalog.daggerheart))
          (key: null, character: DaggerheartCharacter.fromAdversary(source)),
      ];

  Future<void> _add(DaggerheartCharacter character,
      {required bool buffered}) async {
    setState(() => _busy = true);
    final success = await _save(context, () async {
      if (buffered) {
        await DaggerheartMonsterBuffer(widget.box).add(character);
      } else {
        final added =
            character.copyWith(hp: character.maxHp, stress: 0, isEnemy: true);
        await widget.box.add(added.toMap());
      }
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text((buffered ? 'monster_buffered' : 'monster_added').tr())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('monster_database'.tr()),
        actions: [
          IconButton(
            tooltip: 'buffer_tooltip'.tr(),
            onPressed: _busy
                ? null
                : () => showDialog<void>(
                      context: context,
                      builder: (_) => _DaggerheartBufferDialog(box: widget.box),
                    ),
            icon: const Icon(Icons.playlist_add_check),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'add_custom_monster'.tr(),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _DaggerheartCharacterForm(
                box: widget.monsters, isTemplate: true),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'search_name_type_level'.tr(),
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (value) =>
                  setState(() => _query = value.trim().toLowerCase()),
            ),
          ),
          Expanded(
              child: FutureBuilder<List<_CharacterEntry>>(
            future: _predefined,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                    child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${'error'.tr()}: ${snapshot.error}'),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: () =>
                          setState(() => _predefined = _loadAdversaries()),
                    ),
                  ],
                ));
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              return ValueListenableBuilder(
                valueListenable: widget.monsters.listenable(),
                builder: (context, Box<dynamic> _, __) {
                  final all = <_CharacterEntry>[
                    ..._characters(widget.monsters),
                    ...snapshot.data!,
                  ];
                  final entries = all.where((entry) {
                    final c = entry.character;
                    return c.name.toLowerCase().contains(_query) ||
                        c.type.toLowerCase().contains(_query) ||
                        c.level.toString().contains(_query);
                  }).toList();
                  if (entries.isEmpty) {
                    return Center(
                        child: Text((all.isEmpty
                                ? 'no_characters_yet'
                                : 'dh_no_monster_results')
                            .tr()));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: entries.length,
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final c = entry.character;
                      return Card(
                        child: ListTile(
                          title: Text(c.name),
                          subtitle: Text(
                            '${'type'.tr()}: ${c.type} · ${'tier'.tr()}: ${c.level}\n'
                            '${'hp'.tr()}: ${c.maxHp} · ${'difficulty'.tr()}: ${c.difficulty} · '
                            '${'thresholds'.tr()}: ${c.thresholdDisplay}',
                          ),
                          isThreeLine: true,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => entry.key == null
                                  ? _DaggerheartAdversaryDetails(character: c)
                                  : _DaggerheartCharacterForm(
                                      box: widget.monsters,
                                      entry: entry,
                                      isTemplate: true,
                                    ),
                            ),
                          ),
                          trailing: Wrap(
                            children: [
                              IconButton(
                                tooltip: 'dh_add_to_buffer'.tr(),
                                icon: const Icon(Icons.playlist_add),
                                onPressed: _busy
                                    ? null
                                    : () => _add(c, buffered: true),
                              ),
                              IconButton(
                                tooltip: 'add_monster'.tr(),
                                icon: const Icon(Icons.person_add),
                                onPressed: _busy
                                    ? null
                                    : () => _add(c, buffered: false),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          )),
        ],
      ),
    );
  }
}

class _DaggerheartAdversaryDetails extends StatelessWidget {
  final DaggerheartCharacter character;

  const _DaggerheartAdversaryDetails({required this.character});

  @override
  Widget build(BuildContext context) {
    final c = character;
    final source = c.adversarySource!;
    final features = (source['feature'] as List).cast<Map>();
    final experience = source['experience'] as String?;
    return Scaffold(
      appBar: AppBar(title: Text(c.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('${'type'.tr()}: ${c.type} · ${'tier'.tr()}: ${c.level}'),
          Text('${'hp'.tr()}: ${c.hp}/${c.maxHp} · '
              '${'stress'.tr()}: ${c.stress}/${c.stressLimitDisplay}'),
          Text('${'difficulty'.tr()}: ${c.difficulty} · '
              '${'thresholds'.tr()}: ${c.thresholdDisplay}'),
          const SizedBox(height: 12),
          Text(source['description'] as String),
          const SizedBox(height: 12),
          Text('${'attack'.tr()}: ${c.attack} ${source['atk']} · '
              '${source['range']} · ${source['damage']}'),
          Text('${'dh_motives'.tr()}: ${source['motives_and_tactics']}'),
          if (experience != null &&
              experience != 'None' &&
              experience.isNotEmpty)
            Text('${'experience'.tr()}: $experience'),
          const SizedBox(height: 12),
          Text('dh_features'.tr(),
              style: Theme.of(context).textTheme.titleMedium),
          for (final feature in features) ...[
            const SizedBox(height: 12),
            Text(feature['name'] as String,
                style: Theme.of(context).textTheme.titleSmall),
            Text(feature['text'] as String),
          ],
        ],
      ),
    );
  }
}

class _DaggerheartBufferDialog extends StatefulWidget {
  final Box<dynamic> box;

  const _DaggerheartBufferDialog({required this.box});

  @override
  State<_DaggerheartBufferDialog> createState() =>
      _DaggerheartBufferDialogState();
}

class _DaggerheartBufferDialogState extends State<_DaggerheartBufferDialog> {
  bool _busy = false;

  Future<void> _change(Future<void> Function() operation,
      {bool sent = false}) async {
    setState(() => _busy = true);
    final saved = await _save(context, operation);
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved && sent) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('buffer_sent_to_datos'.tr())),
      );
    }
  }

  Future<void> _confirmClear(DaggerheartMonsterBuffer buffer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('clear_buffer'.tr()),
        content: Text('dh_confirm_clear_buffer'.tr()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('cancel'.tr())),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('clear_buffer'.tr())),
        ],
      ),
    );
    if (confirmed == true && mounted) await _change(buffer.clear);
  }

  @override
  Widget build(BuildContext context) {
    final buffer = DaggerheartMonsterBuffer(widget.box);
    return ValueListenableBuilder(
      valueListenable: widget.box.listenable(),
      builder: (context, Box<dynamic> _, __) {
        final entries = buffer.entries;
        return AlertDialog(
          title: Text('buffer_title'.tr()),
          content: SizedBox(
            width: 400,
            child: entries.isEmpty
                ? Text('buffer_empty'.tr())
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: entries.length,
                    itemBuilder: (context, index) {
                      final c = entries[index];
                      return ListTile(
                        title: Text(c.name),
                        subtitle: Text(
                            '${'tier'.tr()}: ${c.level} · ${'hp'.tr()}: ${c.maxHp}'),
                        trailing: IconButton(
                          tooltip: 'delete'.tr(),
                          onPressed: _busy
                              ? null
                              : () => _change(() => buffer.removeAt(index)),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed:
                  _busy || entries.isEmpty ? null : () => _confirmClear(buffer),
              child: Text('clear_buffer'.tr()),
            ),
            TextButton(
              onPressed: _busy ? null : () => Navigator.pop(context),
              child: Text('close'.tr()),
            ),
            ElevatedButton(
              onPressed: _busy || entries.isEmpty
                  ? null
                  : () => _change(buffer.sendToData, sent: true),
              child: Text('add_all_to_datos'.tr()),
            ),
          ],
        );
      },
    );
  }
}

Future<void> _editCharacter(
  BuildContext context,
  Box<dynamic> box, {
  _CharacterEntry? entry,
}) async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => _DaggerheartCharacterForm(box: box, entry: entry),
    ),
  );
}

class _DaggerheartCharacterForm extends StatefulWidget {
  final Box<dynamic> box;
  final _CharacterEntry? entry;
  final bool isTemplate;

  const _DaggerheartCharacterForm({
    required this.box,
    this.entry,
    this.isTemplate = false,
  });

  @override
  State<_DaggerheartCharacterForm> createState() =>
      _DaggerheartCharacterFormState();
}

class _DaggerheartCharacterFormState extends State<_DaggerheartCharacterForm> {
  final _form = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _fields;
  late bool _isEnemy;

  @override
  void initState() {
    super.initState();
    final c = widget.entry?.character;
    _fields = {
      'name': TextEditingController(text: c?.name ?? ''),
      'hp': TextEditingController(text: '${c?.hp ?? 0}'),
      'maxHp': TextEditingController(text: '${c?.maxHp ?? 10}'),
      'difficulty': TextEditingController(text: '${c?.difficulty ?? 10}'),
      'major': TextEditingController(text: c?.majorThreshold?.toString() ?? ''),
      'severe':
          TextEditingController(text: c?.severeThreshold?.toString() ?? ''),
      'level': TextEditingController(text: '${c?.level ?? 1}'),
      'stress': TextEditingController(text: '${c?.stress ?? 0}'),
      'maxStress': TextEditingController(text: '${c?.maxStress ?? 0}'),
      'type': TextEditingController(text: c?.type ?? ''),
      'attack': TextEditingController(text: c?.attack ?? ''),
      'moves': TextEditingController(text: c?.moves ?? ''),
      'armor': TextEditingController(text: '${c?.armor ?? 0}'),
      'maxArmor': TextEditingController(text: '${c?.maxArmor ?? 0}'),
    };
    _isEnemy = widget.isTemplate || (c?.isEnemy ?? false);
  }

  @override
  void dispose() {
    for (final controller in _fields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  int? _number(String key) => int.tryParse(_fields[key]!.text.trim());

  Widget _numberField(String key, String label, {int minimum = 0}) {
    final optionalThreshold =
        (widget.isTemplate || _isEnemy) && (key == 'major' || key == 'severe');
    return TextFormField(
      controller: _fields[key],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        helperText: optionalThreshold ? 'dh_optional_threshold'.tr() : null,
      ),
      validator: (value) {
        if (optionalThreshold && (value?.trim().isEmpty ?? true)) {
          if (key == 'major' && _number('severe') != null) {
            return 'invalid_value'.tr();
          }
          return null;
        }
        final number = int.tryParse(value?.trim() ?? '');
        if (number == null || number < minimum) return 'invalid_value'.tr();
        if (key == 'hp' &&
            _number('maxHp') != null &&
            number > _number('maxHp')!) {
          return 'invalid_value'.tr();
        }
        if (key == 'stress' &&
            _number('maxStress') != null &&
            number > _number('maxStress')!) {
          return 'invalid_value'.tr();
        }
        if (key == 'armor' &&
            _number('maxArmor') != null &&
            number > _number('maxArmor')!) {
          return 'invalid_value'.tr();
        }
        if (key == 'severe' &&
            _number('major') != null &&
            number <= _number('major')!) {
          return 'invalid_value'.tr();
        }
        return null;
      },
    );
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final character = DaggerheartCharacter(
      name: _fields['name']!.text.trim(),
      hp: _number('hp')!,
      maxHp: _number('maxHp')!,
      difficulty: _number('difficulty')!,
      majorThreshold: _number('major'),
      severeThreshold: _number('severe'),
      level: _number('level')!,
      stress: _number('stress')!,
      maxStress: _number('maxStress')!,
      isEnemy: _isEnemy,
      type: _fields['type']!.text.trim(),
      attack: _fields['attack']!.text.trim(),
      moves: _fields['moves']!.text.trim(),
      armor: _number('armor')!,
      maxArmor: _number('maxArmor')!,
      classActions: widget.entry?.character.classActions ?? 0,
      heroicActions: widget.entry?.character.heroicActions ?? 0,
      adversarySource: widget.entry?.character.adversarySource,
    );
    try {
      if (widget.entry == null) {
        await widget.box.add(character.toMap());
      } else {
        await widget.box.put(widget.entry!.key, character.toMap());
      }
      if (mounted) Navigator.pop(context);
    } catch (error, stack) {
      debugPrint('Daggerheart storage error: $error\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${'error'.tr()}: $error')),
        );
      }
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('delete'.tr()),
        content: Text(widget.entry!.character.name),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('cancel'.tr()),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.box.delete(widget.entry!.key);
      if (mounted) Navigator.pop(context);
    } catch (error, stack) {
      debugPrint('Daggerheart storage error: $error\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${'error'.tr()}: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            (widget.entry == null ? 'add_player_enemy' : 'edit_player').tr()),
      ),
      body: Form(
        key: _form,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _fields['name'],
                decoration: InputDecoration(labelText: 'name'.tr()),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'enter_name'.tr()
                    : null,
              ),
              _numberField('hp', 'hp'.tr()),
              _numberField('maxHp', 'max_hp'.tr(), minimum: 1),
              _numberField('difficulty', 'difficulty'.tr()),
              _numberField('major', '${'thresholds'.tr()} - ${'dh_major'.tr()}',
                  minimum: 1),
              _numberField(
                  'severe', '${'thresholds'.tr()} - ${'dh_severe'.tr()}',
                  minimum: 1),
              _numberField('level', 'level'.tr(), minimum: 1),
              _numberField('stress', 'stress'.tr()),
              _numberField('maxStress', '${'stress'.tr()} - ${'total'.tr()}'),
              _numberField('armor', 'armor'.tr()),
              _numberField('maxArmor', '${'armor'.tr()} - ${'total'.tr()}'),
              if (widget.isTemplate || _isEnemy) ...[
                TextFormField(
                    controller: _fields['type'],
                    decoration: InputDecoration(labelText: 'type'.tr())),
                TextFormField(
                    controller: _fields['attack'],
                    decoration: InputDecoration(labelText: 'attack'.tr())),
                TextFormField(
                  controller: _fields['moves'],
                  decoration: InputDecoration(labelText: 'moves'.tr()),
                  minLines: 1,
                  maxLines: 4,
                ),
              ],
              if (!widget.isTemplate)
                SwitchListTile(
                  value: _isEnemy,
                  title: Text('is_enemy'.tr()),
                  onChanged: (value) => setState(() => _isEnemy = value),
                ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _submit, child: Text('save'.tr())),
              if (widget.entry != null)
                TextButton(onPressed: _delete, child: Text('delete'.tr())),
            ],
          ),
        ),
      ),
    );
  }
}

class _DaggerheartActionsScreen extends StatelessWidget {
  final Box<dynamic> box;

  const _DaggerheartActionsScreen({required this.box});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('actions'.tr())),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<dynamic> _, __) {
          final entries = _characters(box);
          if (entries.isEmpty) {
            return Center(child: Text('no_characters_yet'.tr()));
          }
          return ListView.builder(
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final c = entry.character;

              Future<void> increment({required bool heroic}) async {
                await _save(context, () async {
                  final current =
                      DaggerheartCharacter.fromMap(box.get(entry.key) as Map);
                  final updated = heroic
                      ? current.copyWith(
                          heroicActions: current.heroicActions + 1)
                      : current.copyWith(
                          classActions: current.classActions + 1);
                  await box.put(entry.key, updated.toMap());
                });
              }

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name,
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${'hp'.tr()}: ${c.hp}/${c.maxHp}'),
                      LinearProgressIndicator(value: c.hp / c.maxHp),
                      Text('${'class_button'.tr()}: ${c.classActions} | '
                          '${'heroic_button'.tr()}: ${c.heroicActions}'),
                      if (!c.isEnemy)
                        Wrap(
                          spacing: 8,
                          children: [
                            ElevatedButton(
                              onPressed: () => increment(heroic: false),
                              child: Text('class_button'.tr()),
                            ),
                            ElevatedButton(
                              onPressed: () => increment(heroic: true),
                              child: Text('heroic_button'.tr()),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _DaggerheartEncounterScreen extends StatelessWidget {
  final Box<dynamic> box;

  const _DaggerheartEncounterScreen({required this.box});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('encounter'.tr()),
        actions: [
          IconButton(
            tooltip: 'gm_screen'.tr(),
            icon: const Icon(Icons.menu_book),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const DaggerheartReferenceScreen()),
            ),
          ),
          IconButton(
            tooltip: 'dice_tooltip'.tr(),
            icon: const Icon(Icons.casino),
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => const DiceRollerDialog(),
            ),
          ),
          IconButton(
            tooltip: 'dh.combat.action_rolls'.tr(),
            icon: const Icon(Icons.catching_pokemon),
            onPressed: () => _showDice(context),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<dynamic> _, __) {
          final entries = _characters(box);
          if (entries.isEmpty) {
            return Center(child: Text('no_characters_yet'.tr()));
          }
          return ListView(
            children: [
              for (final isEnemy in [true, false]) ...[
                ListTile(title: Text((isEnemy ? 'enemies' : 'players').tr())),
                for (final entry
                    in entries.where((e) => e.character.isEnemy == isEnemy))
                  _EncounterCard(box: box, entry: entry),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _EncounterCard extends StatelessWidget {
  final Box<dynamic> box;
  final _CharacterEntry entry;

  const _EncounterCard({required this.box, required this.entry});

  @override
  Widget build(BuildContext context) {
    final c = entry.character;
    Future<void> update(DaggerheartCharacter value) async {
      await _save(context, () => box.put(entry.key, value.toMap()));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.name, style: Theme.of(context).textTheme.titleMedium),
            Text('${'difficulty'.tr()}: ${c.difficulty} · '
                '${'thresholds'.tr()}: ${c.thresholdDisplay}'),
            if (c.type.isNotEmpty) Text('${'type'.tr()}: ${c.type}'),
            if (c.attack.isNotEmpty) Text('${'attack'.tr()}: ${c.attack}'),
            if (c.moves.isNotEmpty) Text('${'moves'.tr()}: ${c.moves}'),
            if (c.adversarySource != null)
              DaggerheartCombatDetails(source: c.adversarySource!),
            if (c.adversarySource != null)
              TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _DaggerheartAdversaryDetails(character: c),
                  ),
                ),
                icon: const Icon(Icons.info_outline),
                label: Text('dh_adversary_details'.tr()),
              ),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('${'hp'.tr()}: ${c.hp}/${c.maxHp}'),
                IconButton(
                  tooltip: '- ${'hp'.tr()}',
                  onPressed:
                      c.hp > 0 ? () => update(c.copyWith(hp: c.hp - 1)) : null,
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  tooltip: '+ ${'hp'.tr()}',
                  onPressed: c.hp < c.maxHp
                      ? () => update(c.copyWith(hp: c.hp + 1))
                      : null,
                  icon: const Icon(Icons.add),
                ),
                Text('${'stress'.tr()}: ${c.stress}/${c.stressLimitDisplay}'),
                IconButton(
                  tooltip: '- ${'stress'.tr()}',
                  onPressed: c.stress > 0
                      ? () => update(c.copyWith(stress: c.stress - 1))
                      : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                IconButton(
                  tooltip: '+ ${'stress'.tr()}',
                  onPressed: c.stress < c.maxStress
                      ? () => update(c.copyWith(stress: c.stress + 1))
                      : null,
                  icon: const Icon(Icons.add_circle_outline),
                ),
                Text('${'armor'.tr()}: ${c.armor}/${c.maxArmor}'),
                IconButton(
                  tooltip: '- ${'armor'.tr()}',
                  onPressed: c.armor > 0
                      ? () => update(c.copyWith(armor: c.armor - 1))
                      : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                IconButton(
                  tooltip: '+ ${'armor'.tr()}',
                  onPressed: c.armor < c.maxArmor
                      ? () => update(c.copyWith(armor: c.armor + 1))
                      : null,
                  icon: const Icon(Icons.add_circle_outline),
                ),
                TextButton(
                  onPressed: () => _showDamage(context, update, c),
                  child: Text('damage'.tr()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _showDamage(
  BuildContext context,
  Future<void> Function(DaggerheartCharacter) update,
  DaggerheartCharacter character,
) async {
  final controller = TextEditingController();
  final form = GlobalKey<FormState>();
  var useArmor = false;
  final result = await showDialog<({int amount, bool useArmor})>(
    context: context,
    builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
              title: Text('damage'.tr()),
              content: Form(
                key: form,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: controller,
                      keyboardType: TextInputType.number,
                      decoration:
                          InputDecoration(labelText: 'damage_amount'.tr()),
                      validator: (value) {
                        final n = int.tryParse(value?.trim() ?? '');
                        return n == null || n < 0 ? 'invalid_value'.tr() : null;
                      },
                    ),
                    CheckboxListTile(
                      value: useArmor,
                      title: Text('dh.combat.using_armor'.tr()),
                      onChanged: character.armor < character.maxArmor
                          ? (value) => setState(() => useArmor = value ?? false)
                          : null,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('cancel'.tr())),
                ElevatedButton(
                  onPressed: () {
                    if (form.currentState!.validate()) {
                      Navigator.pop(context, (
                        amount: int.parse(controller.text.trim()),
                        useArmor: useArmor
                      ));
                    }
                  },
                  child: Text('apply'.tr()),
                ),
              ],
            )),
  );
  controller.dispose();
  if (result != null && context.mounted) {
    await update(
        character.applyDamage(result.amount, useArmor: result.useArmor));
  }
}

class _DaggerheartMilestoneScreen extends StatefulWidget {
  final Box<dynamic> box;

  const _DaggerheartMilestoneScreen({required this.box});

  @override
  State<_DaggerheartMilestoneScreen> createState() =>
      _DaggerheartMilestoneScreenState();
}

class _DaggerheartMilestoneScreenState
    extends State<_DaggerheartMilestoneScreen> {
  final Set<dynamic> _selected = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('grant_milestone'.tr())),
      body: ValueListenableBuilder(
        valueListenable: widget.box.listenable(),
        builder: (context, Box<dynamic> _, __) {
          final players = _characters(widget.box)
              .where((e) => !e.character.isEnemy)
              .toList();
          if (players.isEmpty) {
            return Center(child: Text('no_players_available'.tr()));
          }
          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    CheckboxListTile(
                      value: players
                          .every((entry) => _selected.contains(entry.key)),
                      title: Text('grant_milestone_all'.tr()),
                      onChanged: (selected) => setState(() {
                        _selected.clear();
                        if (selected == true) {
                          _selected.addAll(players.map((entry) => entry.key));
                        }
                      }),
                    ),
                    for (final entry in players)
                      CheckboxListTile(
                        value: _selected.contains(entry.key),
                        title: Text(entry.character.name),
                        subtitle:
                            Text('${'level'.tr()}: ${entry.character.level}'),
                        onChanged: (selected) => setState(() {
                          if (selected == true) {
                            _selected.add(entry.key);
                          } else {
                            _selected.remove(entry.key);
                          }
                        }),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: _selected.isEmpty
                      ? null
                      : () async {
                          final updates = <dynamic, dynamic>{
                            for (final entry in players
                                .where((e) => _selected.contains(e.key)))
                              entry.key: entry.character
                                  .copyWith(level: entry.character.level + 1)
                                  .toMap(),
                          };
                          final saved = await _save(
                              context, () => widget.box.putAll(updates));
                          if (saved && context.mounted) {
                            setState(_selected.clear);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('milestone_granted'.tr())),
                            );
                          }
                        },
                  child: Text('grant_milestone'.tr()),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

Future<void> _showDice(BuildContext context) async {
  final random = Random();
  int? hope;
  int? fear;
  await showDialog<void>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text('dh.combat.action_rolls'.tr()),
        content: Text(hope == null || fear == null
            ? 'dh.combat.hope_and_fear'.tr()
            : '${'dh_hope_die'.tr()}: $hope\n${'dh_fear_die'.tr()}: $fear\n'
                '${'total'.tr()}: ${hope! + fear!}\n'
                '${hope == fear ? 'dh_critical'.tr() : hope! > fear! ? 'dh_hope'.tr() : 'dh_fear'.tr()}'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('close'.tr())),
          ElevatedButton(
            onPressed: () => setState(() {
              hope = random.nextInt(12) + 1;
              fear = random.nextInt(12) + 1;
            }),
            child: Text('dice_roll'.tr()),
          ),
        ],
      ),
    ),
  );
}
