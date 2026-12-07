import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DaggerheartReferenceScreen extends StatelessWidget {
  const DaggerheartReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const combat = [
      'difficulty',
      'damage_rolls',
      'reaction_rolls',
      'action_rolls',
      'action_roll_results',
      'taking_damage',
      'using_armor',
      'conditions',
      'spotlighting_adversaries',
      'hope_and_fear',
      'death_moves',
      'range_and_distance',
      'tag_team_rolls',
    ];

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${'gm_screen'.tr()} - ${'system_daggerheart'.tr()}'),
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'combat'.tr()),
              Tab(text: 'dh_rests'.tr()),
              Tab(text: 'equipment'.tr()),
              Tab(text: 'gm'.tr()),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              children: [
                for (final section in combat)
                  _ReferenceSection(
                    titleKey: 'dh.combat.$section',
                    contentKeys: ['dh.combat.$section.desc'],
                  ),
              ],
            ),
            ListView(
              children: [
                for (final rest in ['short', 'long'])
                  _ReferenceSection(
                    titleKey: 'dh.rests.$rest.title',
                    contentKeys: ['dh.rests.$rest.desc'],
                  ),
              ],
            ),
            ListView(
              children: [
                ExpansionTile(
                  title: Text('dh.equipment.resource_examples.title'.tr()),
                  children: [
                    for (var i = 1; i <= 12; i++)
                      ListTile(
                        title: Text(
                          'dh.equipment.resource_examples.row_$i.example'.tr(),
                        ),
                        trailing: Text(
                          'dh.equipment.resource_examples.row_$i.amount'.tr(),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            ListView(
              children: [
                _ReferenceSection(
                  titleKey: 'dh.gm.quick_reference.title',
                  contentKeys: [
                    'dh.gm.quick_reference.desc',
                    for (final topic in [
                      'advantage',
                      'disadvantage',
                      'group_action',
                      'helping_ally',
                      'tag_team',
                      'temporary',
                    ])
                      ...[
                        'dh.gm.quick_reference.row_$topic.term',
                        'dh.gm.quick_reference.row_$topic.player',
                        'dh.gm.quick_reference.row_$topic.gm',
                      ],
                  ],
                ),
                _ReferenceSection(
                  titleKey: 'dh.gm.personal_traits.title',
                  contentKeys: [
                    'dh.gm.personal_traits.desc',
                    for (final trait in [
                      'agility',
                      'strength',
                      'finesse',
                      'instinct',
                      'presence',
                      'knowledge',
                    ])
                      ...[
                        'dh.gm.personal_traits.$trait',
                        'dh.gm.personal_traits.$trait.ex',
                      ],
                  ],
                ),
                for (final section in ['best_practices', 'principles'])
                  _ReferenceSection(
                    titleKey: 'dh.gm.$section.title',
                    contentKeys: ['dh.gm.$section.desc'],
                  ),
                _ReferenceSection(
                  titleKey: 'dh.gm.improvised_adversaries.title',
                  contentKeys: [
                    for (var i = 1; i <= 4; i++)
                      'dh.gm.improvised_adversaries.row.$i',
                  ],
                ),
                const _ReferenceSection(
                  titleKey: 'dh.gm.moves.title',
                  contentKeys: [
                    'dh.gm.moves.desc',
                    'dh.gm.moves.example_moves.title',
                    'dh.gm.moves.example_moves.desc',
                  ],
                ),
                _ReferenceSection(
                  titleKey: 'dh.gm.dynamic_countdown.title',
                  contentKeys: [
                    for (var i = 1; i <= 5; i++)
                      'dh.gm.dynamic_countdown.row.$i',
                  ],
                ),
                _ReferenceSection(
                  titleKey: 'dh.gm.fear_per_encounter.title',
                  contentKeys: [
                    for (final scene in [
                      'incidental',
                      'minor',
                      'standard',
                      'major',
                      'climactic',
                    ])
                      'dh.gm.fear_per_encounter.row.$scene',
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ReferenceSection extends StatelessWidget {
  final String titleKey;
  final List<String> contentKeys;

  const _ReferenceSection({
    required this.titleKey,
    required this.contentKeys,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(titleKey.tr()),
      children: [
        for (final key in contentKeys)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(key.tr()),
            ),
          ),
      ],
    );
  }
}
