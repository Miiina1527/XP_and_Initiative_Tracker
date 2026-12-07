import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class CombateTabDnD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('dnd5e_actions_in_combat'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_attack'.tr()),
              subtitle: Text('dnd5e_attack_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_cast_spell'.tr()),
              subtitle: Text('dnd5e_cast_spell_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_dash'.tr()),
              subtitle: Text('dnd5e_dash_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_disengage'.tr()),
              subtitle: Text('dnd5e_disengage_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_dodge'.tr()),
              subtitle: Text('dnd5e_dodge_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_help'.tr()),
              subtitle: Text('dnd5e_help_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_hide'.tr()),
              subtitle: Text('dnd5e_hide_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_ready'.tr()),
              subtitle: Text('dnd5e_ready_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_search'.tr()),
              subtitle: Text('dnd5e_search_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_use_magic_item'.tr()),
              subtitle: Text('dnd5e_use_magic_item_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_use_object'.tr()),
              subtitle: Text('dnd5e_use_object_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_use_special_ability'.tr()),
              subtitle: Text('dnd5e_use_special_ability_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_long_jump'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_long_jump_rule'.tr()),
              subtitle: Text('dnd5e_long_jump_rule_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_high_jump'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_high_jump_rule'.tr()),
              subtitle: Text('dnd5e_high_jump_rule_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_concentration'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_concentration_rules'.tr()),
              subtitle: Text('dnd5e_concentration_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_losing_concentration'.tr()),
              subtitle: Text('dnd5e_losing_concentration_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_things_you_can_do'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_move_speed'.tr()),
              subtitle: Text('dnd5e_move_speed_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_take_action'.tr()),
              subtitle: Text('dnd5e_take_action_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_communicate'.tr()),
              subtitle: Text('dnd5e_communicate_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_interact_object'.tr()),
              subtitle: Text('dnd5e_interact_object_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_combat_conditions'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_condition'.tr())),
                  DataColumn(label: Text('dnd5e_ac_effect'.tr())),
                  DataColumn(label: Text('dnd5e_attack_effect'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('dnd5e_blinded'.tr())), 
                    DataCell(Text('dnd5e_blinded_ac_effect'.tr())), 
                    DataCell(Text('dnd5e_blinded_attack_effect'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_prone'.tr())), 
                    DataCell(Text('dnd5e_prone_ac_effect'.tr())), 
                    DataCell(Text('dnd5e_prone_attack_effect'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_restrained'.tr())), 
                    DataCell(Text('dnd5e_restrained_ac_effect'.tr())), 
                    DataCell(Text('dnd5e_restrained_attack_effect'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_unconscious'.tr())), 
                    DataCell(Text('dnd5e_unconscious_ac_effect'.tr())), 
                    DataCell(Text('dnd5e_unconscious_attack_effect'.tr()))
                  ]),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class CondicionesTabDnD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('dnd5e_conditions'.tr()),
          children: [
            ListTile(
              title: Text('dnd5e_blinded'.tr()),
              subtitle: Text('dnd5e_blinded_full_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_charmed'.tr()),
              subtitle: Text('dnd5e_charmed_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_deafened'.tr()),
              subtitle: Text('dnd5e_deafened_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_frightened'.tr()),
              subtitle: Text('dnd5e_frightened_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_grappled'.tr()),
              subtitle: Text('dnd5e_grappled_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_incapacitated'.tr()),
              subtitle: Text('dnd5e_incapacitated_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_invisible'.tr()),
              subtitle: Text('dnd5e_invisible_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_paralyzed'.tr()),
              subtitle: Text('dnd5e_paralyzed_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_petrified'.tr()),
              subtitle: Text('dnd5e_petrified_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_poisoned'.tr()),
              subtitle: Text('dnd5e_poisoned_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_prone'.tr()),
              subtitle: Text('dnd5e_prone_full_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_restrained'.tr()),
              subtitle: Text('dnd5e_restrained_full_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_stunned'.tr()),
              subtitle: Text('dnd5e_stunned_desc'.tr()),
            ),
            ListTile(
              title: Text('dnd5e_unconscious'.tr()),
              subtitle: Text('dnd5e_unconscious_full_desc'.tr()),
            ),
          ],
        ),
      ],
    );
  }
}

class HabilidadesTabDnD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('dnd5e_setting_dc'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_difficulty'.tr())),
                  DataColumn(label: Text('dnd5e_dc'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('dnd5e_very_easy'.tr())), DataCell(Text('5'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_easy'.tr())), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_moderate'.tr())), DataCell(Text('15'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_hard'.tr())), DataCell(Text('20'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_very_hard'.tr())), DataCell(Text('25'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_nearly_impossible'.tr())), DataCell(Text('30'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_tracking_dcs'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_ground_surface'.tr())),
                  DataColumn(label: Text('dnd5e_dc'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('dnd5e_soft_surface'.tr())), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_dirt_grass'.tr())), DataCell(Text('15'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_bare_stone'.tr())), DataCell(Text('20'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_each_day_passed'.tr())), DataCell(Text('+5'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_creature_left_trail'.tr())), DataCell(Text('-5'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_damage_by_level'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_level'.tr())),
                  DataColumn(label: Text('dnd5e_setback'.tr())),
                  DataColumn(label: Text('dnd5e_dangerous'.tr())),
                  DataColumn(label: Text('dnd5e_deadly_damage'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('1-4')), DataCell(Text('1d10')), DataCell(Text('2d10')), DataCell(Text('4d10'))]),
                  DataRow(cells: [DataCell(Text('5-10')), DataCell(Text('2d10')), DataCell(Text('4d10')), DataCell(Text('10d10'))]),
                  DataRow(cells: [DataCell(Text('11-16')), DataCell(Text('4d10')), DataCell(Text('10d10')), DataCell(Text('18d10'))]),
                  DataRow(cells: [DataCell(Text('17-20')), DataCell(Text('10d10')), DataCell(Text('18d10')), DataCell(Text('24d10'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_object_armor_class'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_substance'.tr())),
                  DataColumn(label: Text('dnd5e_ac'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('dnd5e_cloth_paper_rope'.tr())), DataCell(Text('11'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_crystal_glass_ice'.tr())), DataCell(Text('13'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_wood_bone'.tr())), DataCell(Text('15'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_stone'.tr())), DataCell(Text('17'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_iron_steel'.tr())), DataCell(Text('19'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_mithral'.tr())), DataCell(Text('21'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_adamantine'.tr())), DataCell(Text('23'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_object_hit_points'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_size'.tr())),
                  DataColumn(label: Text('dnd5e_fragile'.tr())),
                  DataColumn(label: Text('dnd5e_resilient'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('dnd5e_tiny_bottle_lock'.tr())), DataCell(Text('2 (1d4)')), DataCell(Text('5 (2d4)'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_small_chest_lute'.tr())), DataCell(Text('3 (1d6)')), DataCell(Text('10 (3d6)'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_medium_barrel_chandelier'.tr())), DataCell(Text('4 (1d8)')), DataCell(Text('18 (4d8)'))]),
                  DataRow(cells: [DataCell(Text('dnd5e_large_cart_window'.tr())), DataCell(Text('5 (1d10)')), DataCell(Text('27 (5d10)'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_skills_abilities'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_skill'.tr())),
                  DataColumn(label: Text('dnd5e_ability'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('dnd5e_acrobatics'.tr())), DataCell(Text('dnd5e_dexterity'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_animal_handling'.tr())), DataCell(Text('dnd5e_wisdom'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_arcana'.tr())), DataCell(Text('dnd5e_intelligence'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_athletics'.tr())), DataCell(Text('dnd5e_strength'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_deception'.tr())), DataCell(Text('dnd5e_charisma'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_history'.tr())), DataCell(Text('dnd5e_intelligence'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_insight'.tr())), DataCell(Text('dnd5e_wisdom'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_intimidation'.tr())), DataCell(Text('dnd5e_charisma'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_investigation'.tr())), DataCell(Text('dnd5e_intelligence'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_medicine'.tr())), DataCell(Text('dnd5e_wisdom'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_nature'.tr())), DataCell(Text('dnd5e_intelligence'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_perception'.tr())), DataCell(Text('dnd5e_wisdom'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_performance'.tr())), DataCell(Text('dnd5e_charisma'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_persuasion'.tr())), DataCell(Text('dnd5e_charisma'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_religion'.tr())), DataCell(Text('dnd5e_intelligence'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_sleight_of_hand'.tr())), DataCell(Text('dnd5e_dexterity'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_stealth'.tr())), DataCell(Text('dnd5e_dexterity'.tr()))]),
                  DataRow(cells: [DataCell(Text('dnd5e_survival'.tr())), DataCell(Text('dnd5e_wisdom'.tr()))]),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class GMTabDnD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('dnd5e_encounter_difficulty'.tr()),
          children: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('dnd5e_xp_thresholds_by_level'.tr()),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_level'.tr())),
                  DataColumn(label: Text('dnd5e_easy'.tr())),
                  DataColumn(label: Text('dnd5e_medium'.tr())),
                  DataColumn(label: Text('dnd5e_hard'.tr())),
                  DataColumn(label: Text('dnd5e_deadly'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('25')), DataCell(Text('50')), DataCell(Text('75')), DataCell(Text('100'))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('50')), DataCell(Text('100')), DataCell(Text('150')), DataCell(Text('200'))]),
                  DataRow(cells: [DataCell(Text('3')), DataCell(Text('75')), DataCell(Text('150')), DataCell(Text('225')), DataCell(Text('400'))]),
                  DataRow(cells: [DataCell(Text('4')), DataCell(Text('125')), DataCell(Text('250')), DataCell(Text('375')), DataCell(Text('500'))]),
                  DataRow(cells: [DataCell(Text('5')), DataCell(Text('250')), DataCell(Text('500')), DataCell(Text('750')), DataCell(Text('1,100'))]),
                  DataRow(cells: [DataCell(Text('6')), DataCell(Text('300')), DataCell(Text('600')), DataCell(Text('900')), DataCell(Text('1,400'))]),
                  DataRow(cells: [DataCell(Text('7')), DataCell(Text('350')), DataCell(Text('750')), DataCell(Text('1,100')), DataCell(Text('1,700'))]),
                  DataRow(cells: [DataCell(Text('8')), DataCell(Text('450')), DataCell(Text('900')), DataCell(Text('1,400')), DataCell(Text('2,100'))]),
                  DataRow(cells: [DataCell(Text('9')), DataCell(Text('550')), DataCell(Text('1,100')), DataCell(Text('1,600')), DataCell(Text('2,400'))]),
                  DataRow(cells: [DataCell(Text('10')), DataCell(Text('600')), DataCell(Text('1,200')), DataCell(Text('1,900')), DataCell(Text('2,800'))]),
                  DataRow(cells: [DataCell(Text('11')), DataCell(Text('800')), DataCell(Text('1,600')), DataCell(Text('2,400')), DataCell(Text('3,600'))]),
                  DataRow(cells: [DataCell(Text('12')), DataCell(Text('1,000')), DataCell(Text('2,000')), DataCell(Text('3,000')), DataCell(Text('4,500'))]),
                  DataRow(cells: [DataCell(Text('13')), DataCell(Text('1,100')), DataCell(Text('2,200')), DataCell(Text('3,400')), DataCell(Text('5,100'))]),
                  DataRow(cells: [DataCell(Text('14')), DataCell(Text('1,250')), DataCell(Text('2,500')), DataCell(Text('3,800')), DataCell(Text('5,700'))]),
                  DataRow(cells: [DataCell(Text('15')), DataCell(Text('1,400')), DataCell(Text('2,800')), DataCell(Text('4,300')), DataCell(Text('6,400'))]),
                  DataRow(cells: [DataCell(Text('16')), DataCell(Text('1,600')), DataCell(Text('3,200')), DataCell(Text('4,800')), DataCell(Text('7,200'))]),
                  DataRow(cells: [DataCell(Text('17')), DataCell(Text('2,000')), DataCell(Text('3,900')), DataCell(Text('5,900')), DataCell(Text('8,800'))]),
                  DataRow(cells: [DataCell(Text('18')), DataCell(Text('2,100')), DataCell(Text('4,200')), DataCell(Text('6,300')), DataCell(Text('9,500'))]),
                  DataRow(cells: [DataCell(Text('19')), DataCell(Text('2,400')), DataCell(Text('4,900')), DataCell(Text('7,300')), DataCell(Text('10,900'))]),
                  DataRow(cells: [DataCell(Text('20')), DataCell(Text('2,800')), DataCell(Text('5,700')), DataCell(Text('8,500')), DataCell(Text('12,700'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_travel_pace'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_pace'.tr())),
                  DataColumn(label: Text('dnd5e_minute'.tr())),
                  DataColumn(label: Text('dnd5e_hour'.tr())),
                  DataColumn(label: Text('dnd5e_day'.tr())),
                  DataColumn(label: Text('dnd5e_effect'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('dnd5e_fast'.tr())),
                    DataCell(Text('400 ft')),
                    DataCell(Text('4 mi')),
                    DataCell(Text('30 mi')),
                    DataCell(Text('dnd5e_minus_5_perception'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_normal'.tr())),
                    DataCell(Text('300 ft')),
                    DataCell(Text('3 mi')),
                    DataCell(Text('24 mi')),
                    DataCell(Text('—'))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_slow'.tr())),
                    DataCell(Text('200 ft')),
                    DataCell(Text('2 mi')),
                    DataCell(Text('18 mi')),
                    DataCell(Text('dnd5e_stealth_possible'.tr()))
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_cover'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_cover_type'.tr())),
                  DataColumn(label: Text('dnd5e_ac_bonus'.tr())),
                  DataColumn(label: Text('dnd5e_dex_save_bonus'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('dnd5e_half_cover'.tr())),
                    DataCell(Text('+2')),
                    DataCell(Text('+2'))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_three_quarters_cover'.tr())),
                    DataCell(Text('+5')),
                    DataCell(Text('+5'))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_total_cover'.tr())),
                    DataCell(Text('dnd5e_cannot_be_targeted'.tr())),
                    DataCell(Text('dnd5e_no_damage'.tr()))
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_light_and_vision'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_light_level'.tr())),
                  DataColumn(label: Text('dnd5e_effect'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('dnd5e_bright_light'.tr())),
                    DataCell(Text('dnd5e_normal_vision'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_dim_light'.tr())),
                    DataCell(Text('dnd5e_lightly_obscured'.tr()))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_darkness'.tr())),
                    DataCell(Text('dnd5e_heavily_obscured'.tr()))
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_encounter_distance'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_terrain'.tr())),
                  DataColumn(label: Text('dnd5e_encounter_distance'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('dnd5e_arctic_desert_farmland_grassland_hills'.tr())),
                    DataCell(Text('6d6 × 10 ft'))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_forest_swamp_mountains_jungle'.tr())),
                    DataCell(Text('2d8 × 10 ft'))
                  ]),
                  DataRow(cells: [
                    DataCell(Text('dnd5e_urban'.tr())),
                    DataCell(Text('2d6 × 10 ft'))
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('dnd5e_encounter_multipliers'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('dnd5e_number_of_monsters'.tr())),
                  DataColumn(label: Text('dnd5e_multiplier'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('×1'))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('×1.5'))]),
                  DataRow(cells: [DataCell(Text('3-6')), DataCell(Text('×2'))]),
                  DataRow(cells: [DataCell(Text('7-10')), DataCell(Text('×2.5'))]),
                  DataRow(cells: [DataCell(Text('11-14')), DataCell(Text('×3'))]),
                  DataRow(cells: [DataCell(Text('15+')), DataCell(Text('×4'))]),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}