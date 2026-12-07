import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class CombateTabPF1e extends StatelessWidget {
  const CombateTabPF1e();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text("armor_class_modifiers".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text("defender_is".tr())),
                  DataColumn(label: Text("melee".tr())),
                  DataColumn(label: Text("ranged".tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text("behind_cover".tr())), DataCell(Text('+4')), DataCell(Text('+4'))]),
                  DataRow(cells: [DataCell(Text("blinded".tr())), DataCell(Text('-2')), DataCell(Text('-2'))]),
                  DataRow(cells: [DataCell(Text("concealed_or_invisible".tr())), DataCell(Text("see_concealment".tr())), DataCell(Text("see_concealment".tr()))]),
                  DataRow(cells: [DataCell(Text("cowering".tr())), DataCell(Text('-2')), DataCell(Text('-2'))]),
                  DataRow(cells: [DataCell(Text("entangled".tr())), DataCell(Text('+0²')), DataCell(Text('+0²'))]),
                  DataRow(cells: [DataCell(Text("flat_footed".tr())), DataCell(Text('+0¹')), DataCell(Text('+0¹'))]),
                  DataRow(cells: [DataCell(Text("grappling_not_attacker".tr())), DataCell(Text('+0')), DataCell(Text('+0'))]),
                  DataRow(cells: [DataCell(Text("helpless".tr())), DataCell(Text('-4³')), DataCell(Text('+0³'))]),
                  DataRow(cells: [DataCell(Text("kneeling_or_sitting".tr())), DataCell(Text('-2')), DataCell(Text('+2'))]),
                  DataRow(cells: [DataCell(Text("pinned".tr())), DataCell(Text('-4³')), DataCell(Text('+0³'))]),
                  DataRow(cells: [DataCell(Text("prone".tr())), DataCell(Text('-4')), DataCell(Text('+4'))]),
                  DataRow(cells: [DataCell(Text("squeezing_through_space".tr())), DataCell(Text('-4')), DataCell(Text('-4'))]),
                  DataRow(cells: [DataCell(Text("stunned".tr())), DataCell(Text('-2')), DataCell(Text('-2'))]),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ac_note_1".tr()),
                  Text("ac_note_2".tr()),
                  Text("ac_note_3".tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("attack_roll_modifiers".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text("attacker_is".tr())),
                  DataColumn(label: Text("melee".tr())),
                  DataColumn(label: Text("ranged".tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text("dazzled".tr())), DataCell(Text('-1')), DataCell(Text('-1'))]),
                  DataRow(cells: [DataCell(Text("entangled".tr())), DataCell(Text('-2¹')), DataCell(Text('-2¹'))]),
                  DataRow(cells: [DataCell(Text("flanking_defender".tr())), DataCell(Text('+2')), DataCell(Text('—'))]),
                  DataRow(cells: [DataCell(Text("invisible".tr())), DataCell(Text('+2²')), DataCell(Text('+2²'))]),
                  DataRow(cells: [DataCell(Text("on_higher_ground".tr())), DataCell(Text('+1')), DataCell(Text('+0'))]),
                  DataRow(cells: [DataCell(Text("prone".tr())), DataCell(Text('-4³')), DataCell(Text('—³'))]),
                  DataRow(cells: [DataCell(Text("shaken_or_frightened".tr())), DataCell(Text('-2')), DataCell(Text('-2'))]),
                  DataRow(cells: [DataCell(Text("squeezing_through_space".tr())), DataCell(Text('-4')), DataCell(Text('-4'))]),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("attack_note_1".tr()),
                  Text("attack_note_2".tr()),
                  Text("attack_note_3".tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("combat_maneuvers".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('cmb_formula'.tr()),
                  Text('cmd_formula'.tr()),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('maneuver'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                        DataColumn(label: Text('effect'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text('bull_rush'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('bull_rush_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('dirty_trick'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('dirty_trick_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('disarm'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('disarm_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('drag'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('drag_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('grapple'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('grapple_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('overrun'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('overrun_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('reposition'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('reposition_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('steal'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('steal_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('sunder'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('sunder_effect'.tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('trip'.tr(), style: TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text('trip_effect'.tr())),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("concentration_checks".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('situation'.tr())),
                  DataColumn(label: Text('concentration_check_dc'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('cast_defensively'.tr())), DataCell(Text('15_plus_double_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('injured_while_casting'.tr())), DataCell(Text('10_plus_damage_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('continuous_damage_while_casting'.tr())), DataCell(Text('10_plus_half_damage_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('affected_by_non_damaging_spell'.tr())), DataCell(Text('dc_of_spell_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('grappled_or_pinned_while_casting'.tr())), DataCell(Text('10_plus_cmb_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('vigorous_motion_while_casting'.tr())), DataCell(Text('10_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('violent_motion_while_casting'.tr())), DataCell(Text('15_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('extremely_violent_motion'.tr())), DataCell(Text('20_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('wind_with_rain_or_sleet'.tr())), DataCell(Text('5_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('wind_with_hail_and_debris'.tr())), DataCell(Text('10_plus_spell_level'.tr()))]),
                  DataRow(cells: [DataCell(Text('weather_caused_by_spell'.tr())), DataCell(Text('see_spell'.tr()))]),
                  DataRow(cells: [DataCell(Text('entangled_while_casting'.tr())), DataCell(Text('15_plus_spell_level'.tr()))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("two_weapon_fighting_penalties".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('circumstances'.tr())),
                  DataColumn(label: Text('primary_hand'.tr())),
                  DataColumn(label: Text('off_hand'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('normal_penalties'.tr())), DataCell(Text('-6')), DataCell(Text('-10'))]),
                  DataRow(cells: [DataCell(Text('off_hand_weapon_is_light'.tr())), DataCell(Text('-4')), DataCell(Text('-8'))]),
                  DataRow(cells: [DataCell(Text('two_weapon_fighting_feat'.tr())), DataCell(Text('-4')), DataCell(Text('-4'))]),
                  DataRow(cells: [DataCell(Text('light_weapon_and_feat'.tr())), DataCell(Text('-2')), DataCell(Text('-2'))]),
                ],
              ),
            ),
          ],
        ),
        // ...agrega más ExpansionTiles para otras secciones de combate
      ],
    );
  }
}

class CondicionesTabPF1e extends StatelessWidget {
  const CondicionesTabPF1e();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text("common_conditions".tr()),
          children: [
            ListTile(
              title: Text('blinded_condition'.tr()),
              subtitle: Text('blinded_description'.tr()),
            ),
            ListTile(
              title: Text('stunned_condition'.tr()),
              subtitle: Text('stunned_description'.tr()),
            ),
            ListTile(
              title: Text('blind_condition'.tr()),
              subtitle: Text('blind_description'.tr()),
            ),
            ListTile(
              title: Text('concentrated_condition'.tr()),
              subtitle: Text('concentrated_description'.tr()),
            ),
            ListTile(
              title: Text('disarmed_condition'.tr()),
              subtitle: Text('disarmed_description'.tr()),
            ),
            ListTile(
              title: Text('damaged_condition'.tr()),
              subtitle: Text('damaged_description'.tr()),
            ),
            ListTile(
              title: Text('fatigued_condition'.tr()),
              subtitle: Text('fatigued_description'.tr()),
            ),
            ListTile(
              title: Text('injured_condition'.tr()),
              subtitle: Text('injured_description'.tr()),
            ),
            ListTile(
              title: Text('unconscious_condition'.tr()),
              subtitle: Text('unconscious_description'.tr()),
            ),
            ListTile(
              title: Text('intimidated_condition'.tr()),
              subtitle: Text('intimidated_description'.tr()),
            ),
            ListTile(
              title: Text('paralyzed_condition'.tr()),
              subtitle: Text('paralyzed_description'.tr()),
            ),
            ListTile(
              title: Text('dazed_condition'.tr()),
              subtitle: Text('dazed_description'.tr()),
            ),
            ListTile(
              title: Text('prone_condition'.tr()),
              subtitle: Text('prone_description'.tr()),
            ),
            ListTile(
              title: Text('bleeding_condition'.tr()),
              subtitle: Text('bleeding_description'.tr()),
            ),
            ListTile(
              title: Text('deaf_condition'.tr()),
              subtitle: Text('deaf_description'.tr()),
            ),
            ListTile(
              title: Text('shaky_condition'.tr()),
              subtitle: Text('shaky_description'.tr()),
            ),
            ListTile(
              title: Text('prone_lying_condition'.tr()),
              subtitle: Text('prone_lying_description'.tr()),
            ),
            ListTile(
              title: Text('vulnerable_condition'.tr()),
              subtitle: Text('vulnerable_description'.tr()),
            ),
          ],
        ),
      ],
    );
  }
}

class EquipoTab extends StatelessWidget {
  const EquipoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text("armor_weapon_hardness_hp".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('weapon_or_shield'.tr())),
                  DataColumn(label: Text('hardness_1'.tr())),
                  DataColumn(label: Text('hit_points_2_3'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('light_blade'.tr())), DataCell(Text('10')), DataCell(Text('2'))]),
                  DataRow(cells: [DataCell(Text('one_handed_blade'.tr())), DataCell(Text('10')), DataCell(Text('5'))]),
                  DataRow(cells: [DataCell(Text('two_handed_blade'.tr())), DataCell(Text('10')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('light_metal_hafted_weapon'.tr())), DataCell(Text('10')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('one_handed_metal_hafted_weapon'.tr())), DataCell(Text('10')), DataCell(Text('20'))]),
                  DataRow(cells: [DataCell(Text('light_hafted_weapon'.tr())), DataCell(Text('5')), DataCell(Text('2'))]),
                  DataRow(cells: [DataCell(Text('one_handed_hafted_weapon'.tr())), DataCell(Text('5')), DataCell(Text('5'))]),
                  DataRow(cells: [DataCell(Text('two_handed_hafted_weapon'.tr())), DataCell(Text('5')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('projectile_weapon'.tr())), DataCell(Text('5')), DataCell(Text('5'))]),
                  DataRow(cells: [DataCell(Text('armor'.tr())), DataCell(Text('special_4'.tr())), DataCell(Text('armor_bonus_x5'.tr()))]),
                  DataRow(cells: [DataCell(Text('buckler'.tr())), DataCell(Text('10')), DataCell(Text('5'))]),
                  DataRow(cells: [DataCell(Text('light_wooden_shield'.tr())), DataCell(Text('5')), DataCell(Text('7'))]),
                  DataRow(cells: [DataCell(Text('heavy_wooden_shield'.tr())), DataCell(Text('5')), DataCell(Text('15'))]),
                  DataRow(cells: [DataCell(Text('light_steel_shield'.tr())), DataCell(Text('10')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('heavy_steel_shield'.tr())), DataCell(Text('10')), DataCell(Text('20'))]),
                  DataRow(cells: [DataCell(Text('tower_shield'.tr())), DataCell(Text('5')), DataCell(Text('20'))]),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('hardness_note_1'.tr()),
                  Text('hardness_note_2'.tr()),
                  Text('hardness_note_3'.tr()),
                  Text('hardness_note_4'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("breaking_items".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('breaking_items_table_title'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('strength_check_to'.tr())),
                        DataColumn(label: Text('dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('break_down_simple_door'.tr())), DataCell(Text('13'))]),
                        DataRow(cells: [DataCell(Text('break_down_good_door'.tr())), DataCell(Text('18'))]),
                        DataRow(cells: [DataCell(Text('break_down_strong_door'.tr())), DataCell(Text('23'))]),
                        DataRow(cells: [DataCell(Text('burst_rope_bonds'.tr())), DataCell(Text('23'))]),
                        DataRow(cells: [DataCell(Text('bend_iron_bars'.tr())), DataCell(Text('24'))]),
                        DataRow(cells: [DataCell(Text('break_down_barred_door'.tr())), DataCell(Text('25'))]),
                        DataRow(cells: [DataCell(Text('burst_chain_bonds'.tr())), DataCell(Text('26'))]),
                        DataRow(cells: [DataCell(Text('break_down_iron_door'.tr())), DataCell(Text('28'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('condition'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('condition'.tr())),
                        DataColumn(label: Text('dc_adjustment'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('hold_portal'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('arcane_lock'.tr())), DataCell(Text('+10'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('dc_adjustment_note'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("object_hardness_hp".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('object'.tr())),
                  DataColumn(label: Text('hardness'.tr())),
                  DataColumn(label: Text('hit_points'.tr())),
                  DataColumn(label: Text('dc'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('rope_1_in_diameter'.tr())), DataCell(Text('0')), DataCell(Text('2')), DataCell(Text('23'))]),
                  DataRow(cells: [DataCell(Text('simple_wooden_door'.tr())), DataCell(Text('5')), DataCell(Text('10')), DataCell(Text('13'))]),
                  DataRow(cells: [DataCell(Text('small_chest'.tr())), DataCell(Text('5')), DataCell(Text('1')), DataCell(Text('17'))]),
                  DataRow(cells: [DataCell(Text('good_wooden_door'.tr())), DataCell(Text('5')), DataCell(Text('15')), DataCell(Text('18'))]),
                  DataRow(cells: [DataCell(Text('treasure_chest'.tr())), DataCell(Text('5')), DataCell(Text('15')), DataCell(Text('23'))]),
                  DataRow(cells: [DataCell(Text('strong_wooden_door'.tr())), DataCell(Text('5')), DataCell(Text('20')), DataCell(Text('23'))]),
                  DataRow(cells: [DataCell(Text('masonry_wall_1_ft_thick'.tr())), DataCell(Text('8')), DataCell(Text('90')), DataCell(Text('35'))]),
                  DataRow(cells: [DataCell(Text('hewn_stone_3_ft_thick'.tr())), DataCell(Text('8')), DataCell(Text('540')), DataCell(Text('50'))]),
                  DataRow(cells: [DataCell(Text('chain'.tr())), DataCell(Text('10')), DataCell(Text('5')), DataCell(Text('26'))]),
                  DataRow(cells: [DataCell(Text('manacles'.tr())), DataCell(Text('10')), DataCell(Text('10')), DataCell(Text('26'))]),
                  DataRow(cells: [DataCell(Text('masterwork_manacles'.tr())), DataCell(Text('10')), DataCell(Text('10')), DataCell(Text('28'))]),
                  DataRow(cells: [DataCell(Text('iron_door_2_in_thick'.tr())), DataCell(Text('10')), DataCell(Text('60')), DataCell(Text('28'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("substance_hardness_hp".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('substance'.tr())),
                  DataColumn(label: Text('hardness'.tr())),
                  DataColumn(label: Text('hit_points'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('glass'.tr())), DataCell(Text('1')), DataCell(Text('1_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('paper_or_cloth'.tr())), DataCell(Text('0')), DataCell(Text('2_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('rope'.tr())), DataCell(Text('0')), DataCell(Text('2_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('ice'.tr())), DataCell(Text('0')), DataCell(Text('3_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('leather_or_hide'.tr())), DataCell(Text('2')), DataCell(Text('5_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('wood'.tr())), DataCell(Text('5')), DataCell(Text('10_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('stone'.tr())), DataCell(Text('8')), DataCell(Text('15_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('iron_or_steel'.tr())), DataCell(Text('10')), DataCell(Text('30_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('mithral'.tr())), DataCell(Text('15')), DataCell(Text('30_per_in_thickness'.tr()))]),
                  DataRow(cells: [DataCell(Text('adamantine'.tr())), DataCell(Text('20')), DataCell(Text('40_per_in_thickness'.tr()))]),
                ],
              ),
            ),
          ],
        ),
        // ...agrega más ExpansionTiles para otras tablas de equipo
      ],
    );
  }
}

class GMTabPF1e extends StatelessWidget {
  const GMTabPF1e();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text("experience_point_awards".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('cr'.tr())),
                  DataColumn(label: Text('total_xp'.tr())),
                  DataColumn(label: Text('party_1_3'.tr())),
                  DataColumn(label: Text('party_4_5'.tr())),
                  DataColumn(label: Text('party_6_plus'.tr())),
                ],
                rows: const [
                  DataRow(cells: [DataCell(Text('1/8')), DataCell(Text('50')), DataCell(Text('15')), DataCell(Text('15')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('1/6')), DataCell(Text('65')), DataCell(Text('20')), DataCell(Text('15')), DataCell(Text('10'))]),
                  DataRow(cells: [DataCell(Text('1/4')), DataCell(Text('100')), DataCell(Text('25')), DataCell(Text('25')), DataCell(Text('15'))]),
                  DataRow(cells: [DataCell(Text('1/3')), DataCell(Text('135')), DataCell(Text('35')), DataCell(Text('25')), DataCell(Text('25'))]),
                  DataRow(cells: [DataCell(Text('1/2')), DataCell(Text('200')), DataCell(Text('50')), DataCell(Text('35')), DataCell(Text('35'))]),
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('400')), DataCell(Text('135')), DataCell(Text('100')), DataCell(Text('65'))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('600')), DataCell(Text('200')), DataCell(Text('150')), DataCell(Text('100'))]),
                  DataRow(cells: [DataCell(Text('3')), DataCell(Text('800')), DataCell(Text('265')), DataCell(Text('200')), DataCell(Text('135'))]),
                  DataRow(cells: [DataCell(Text('4')), DataCell(Text('1,200')), DataCell(Text('400')), DataCell(Text('300')), DataCell(Text('200'))]),
                  DataRow(cells: [DataCell(Text('5')), DataCell(Text('1,600')), DataCell(Text('535')), DataCell(Text('400')), DataCell(Text('265'))]),
                  DataRow(cells: [DataCell(Text('6')), DataCell(Text('2,400')), DataCell(Text('800')), DataCell(Text('600')), DataCell(Text('400'))]),
                  DataRow(cells: [DataCell(Text('7')), DataCell(Text('3,200')), DataCell(Text('1,070')), DataCell(Text('800')), DataCell(Text('535'))]),
                  DataRow(cells: [DataCell(Text('8')), DataCell(Text('4,800')), DataCell(Text('1,600')), DataCell(Text('1,200')), DataCell(Text('800'))]),
                  DataRow(cells: [DataCell(Text('9')), DataCell(Text('6,400')), DataCell(Text('2,130')), DataCell(Text('1,600')), DataCell(Text('1,070'))]),
                  DataRow(cells: [DataCell(Text('10')), DataCell(Text('9,600')), DataCell(Text('3,200')), DataCell(Text('2,400')), DataCell(Text('1,600'))]),
                  DataRow(cells: [DataCell(Text('11')), DataCell(Text('12,800')), DataCell(Text('4,270')), DataCell(Text('3,200')), DataCell(Text('2,130'))]),
                  DataRow(cells: [DataCell(Text('12')), DataCell(Text('19,200')), DataCell(Text('6,400')), DataCell(Text('4,800')), DataCell(Text('3,200'))]),
                  DataRow(cells: [DataCell(Text('13')), DataCell(Text('25,600')), DataCell(Text('8,530')), DataCell(Text('6,400')), DataCell(Text('4,270'))]),
                  DataRow(cells: [DataCell(Text('14')), DataCell(Text('38,400')), DataCell(Text('12,800')), DataCell(Text('9,600')), DataCell(Text('6,400'))]),
                  DataRow(cells: [DataCell(Text('15')), DataCell(Text('51,200')), DataCell(Text('17,100')), DataCell(Text('12,800')), DataCell(Text('8,530'))]),
                  DataRow(cells: [DataCell(Text('16')), DataCell(Text('76,800')), DataCell(Text('25,600')), DataCell(Text('19,200')), DataCell(Text('12,800'))]),
                  DataRow(cells: [DataCell(Text('17')), DataCell(Text('102,400')), DataCell(Text('34,100')), DataCell(Text('25,600')), DataCell(Text('17,100'))]),
                  DataRow(cells: [DataCell(Text('18')), DataCell(Text('153,600')), DataCell(Text('51,200')), DataCell(Text('38,400')), DataCell(Text('25,600'))]),
                  DataRow(cells: [DataCell(Text('19')), DataCell(Text('204,800')), DataCell(Text('68,300')), DataCell(Text('51,200')), DataCell(Text('34,100'))]),
                  DataRow(cells: [DataCell(Text('20')), DataCell(Text('307,200')), DataCell(Text('102,000')), DataCell(Text('76,800')), DataCell(Text('51,200'))]),
                  DataRow(cells: [DataCell(Text('21')), DataCell(Text('409,600')), DataCell(Text('137,000')), DataCell(Text('102,400')), DataCell(Text('68,300'))]),
                  DataRow(cells: [DataCell(Text('22')), DataCell(Text('614,400')), DataCell(Text('205,000')), DataCell(Text('153,600')), DataCell(Text('102,400'))]),
                  DataRow(cells: [DataCell(Text('23')), DataCell(Text('819,200')), DataCell(Text('273,000')), DataCell(Text('204,800')), DataCell(Text('137,000'))]),
                  DataRow(cells: [DataCell(Text('24')), DataCell(Text('1,228,800')), DataCell(Text('410,000')), DataCell(Text('307,200')), DataCell(Text('204,800'))]),
                  DataRow(cells: [DataCell(Text('25')), DataCell(Text('1,638,400')), DataCell(Text('546,000')), DataCell(Text('409,600')), DataCell(Text('273,000'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("treasure_values_per_encounter".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('average_party_level'.tr())),
                  DataColumn(label: Text('slow'.tr())),
                  DataColumn(label: Text('medium'.tr())),
                  DataColumn(label: Text('fast'.tr())),
                ],
                rows: const [
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('170 gp')), DataCell(Text('260 gp')), DataCell(Text('400 gp'))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('350 gp')), DataCell(Text('550 gp')), DataCell(Text('800 gp'))]),
                  DataRow(cells: [DataCell(Text('3')), DataCell(Text('550 gp')), DataCell(Text('800 gp')), DataCell(Text('1,200 gp'))]),
                  DataRow(cells: [DataCell(Text('4')), DataCell(Text('750 gp')), DataCell(Text('1,150 gp')), DataCell(Text('1,700 gp'))]),
                  DataRow(cells: [DataCell(Text('5')), DataCell(Text('1,000 gp')), DataCell(Text('1,550 gp')), DataCell(Text('2,300 gp'))]),
                  DataRow(cells: [DataCell(Text('6')), DataCell(Text('1,350 gp')), DataCell(Text('2,000 gp')), DataCell(Text('3,000 gp'))]),
                  DataRow(cells: [DataCell(Text('7')), DataCell(Text('1,750 gp')), DataCell(Text('2,600 gp')), DataCell(Text('3,900 gp'))]),
                  DataRow(cells: [DataCell(Text('8')), DataCell(Text('2,200 gp')), DataCell(Text('3,350 gp')), DataCell(Text('5,000 gp'))]),
                  DataRow(cells: [DataCell(Text('9')), DataCell(Text('2,850 gp')), DataCell(Text('4,250 gp')), DataCell(Text('6,400 gp'))]),
                  DataRow(cells: [DataCell(Text('10')), DataCell(Text('3,650 gp')), DataCell(Text('5,450 gp')), DataCell(Text('8,200 gp'))]),
                  DataRow(cells: [DataCell(Text('11')), DataCell(Text('4,650 gp')), DataCell(Text('7,000 gp')), DataCell(Text('10,500 gp'))]),
                  DataRow(cells: [DataCell(Text('12')), DataCell(Text('6,000 gp')), DataCell(Text('9,000 gp')), DataCell(Text('13,500 gp'))]),
                  DataRow(cells: [DataCell(Text('13')), DataCell(Text('7,750 gp')), DataCell(Text('11,600 gp')), DataCell(Text('17,500 gp'))]),
                  DataRow(cells: [DataCell(Text('14')), DataCell(Text('10,000 gp')), DataCell(Text('15,000 gp')), DataCell(Text('22,000 gp'))]),
                  DataRow(cells: [DataCell(Text('15')), DataCell(Text('13,000 gp')), DataCell(Text('19,500 gp')), DataCell(Text('29,000 gp'))]),
                  DataRow(cells: [DataCell(Text('16')), DataCell(Text('16,500 gp')), DataCell(Text('25,000 gp')), DataCell(Text('38,000 gp'))]),
                  DataRow(cells: [DataCell(Text('17')), DataCell(Text('22,000 gp')), DataCell(Text('32,000 gp')), DataCell(Text('48,000 gp'))]),
                  DataRow(cells: [DataCell(Text('18')), DataCell(Text('28,000 gp')), DataCell(Text('41,000 gp')), DataCell(Text('62,000 gp'))]),
                  DataRow(cells: [DataCell(Text('19')), DataCell(Text('35,000 gp')), DataCell(Text('53,000 gp')), DataCell(Text('79,000 gp'))]),
                  DataRow(cells: [DataCell(Text('20')), DataCell(Text('44,000 gp')), DataCell(Text('67,000 gp')), DataCell(Text('100,000 gp'))]),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('treasure_encounter_note_1'.tr()),
                  Text('treasure_encounter_note_2'.tr()),
                  Text('treasure_encounter_note_3'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("character_wealth_by_level".tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pc_level'.tr())),
                  DataColumn(label: Text('wealth'.tr())),
                ],
                rows: [
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('varies_asterisk'.tr()))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('1,000 gp'))]),
                  DataRow(cells: [DataCell(Text('3')), DataCell(Text('3,000 gp'))]),
                  DataRow(cells: [DataCell(Text('4')), DataCell(Text('6,000 gp'))]),
                  DataRow(cells: [DataCell(Text('5')), DataCell(Text('10,500 gp'))]),
                  DataRow(cells: [DataCell(Text('6')), DataCell(Text('16,000 gp'))]),
                  DataRow(cells: [DataCell(Text('7')), DataCell(Text('23,500 gp'))]),
                  DataRow(cells: [DataCell(Text('8')), DataCell(Text('33,000 gp'))]),
                  DataRow(cells: [DataCell(Text('9')), DataCell(Text('46,000 gp'))]),
                  DataRow(cells: [DataCell(Text('10')), DataCell(Text('62,000 gp'))]),
                  DataRow(cells: [DataCell(Text('11')), DataCell(Text('82,000 gp'))]),
                  DataRow(cells: [DataCell(Text('12')), DataCell(Text('108,000 gp'))]),
                  DataRow(cells: [DataCell(Text('13')), DataCell(Text('140,000 gp'))]),
                  DataRow(cells: [DataCell(Text('14')), DataCell(Text('185,000 gp'))]),
                  DataRow(cells: [DataCell(Text('15')), DataCell(Text('240,000 gp'))]),
                  DataRow(cells: [DataCell(Text('16')), DataCell(Text('315,000 gp'))]),
                  DataRow(cells: [DataCell(Text('17')), DataCell(Text('410,000 gp'))]),
                  DataRow(cells: [DataCell(Text('18')), DataCell(Text('530,000 gp'))]),
                  DataRow(cells: [DataCell(Text('19')), DataCell(Text('685,000 gp'))]),
                  DataRow(cells: [DataCell(Text('20')), DataCell(Text('880,000 gp'))]),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('wealth_note_1'.tr()),
                  Text('wealth_note_2'.tr()),
                  Text('wealth_note_3'.tr()),
                ],
              ),
            ),
          ],
        ),
        // ...agrega más ExpansionTiles para otras tablas de GM
      ],
    );
  }
}

class HabilidadesTab extends StatelessWidget {
  const HabilidadesTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text("acrobatics".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('move_across_narrow_surface'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('width'.tr())),
                        DataColumn(label: Text('acrobatics_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('greater_than_3_feet_wide'.tr())), DataCell(Text('0¹'))]),
                        DataRow(cells: [DataCell(Text('1_3_feet_wide'.tr())), DataCell(Text('5¹'))]),
                        DataRow(cells: [DataCell(Text('7_11_inches_wide'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('2_6_inches_wide'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('less_than_2_inches_wide'.tr())), DataCell(Text('20'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('move_through_threatened_area'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('action'.tr())),
                        DataColumn(label: Text('acrobatics_dc_2'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('move_through_threatened_area_action'.tr())), DataCell(Text('opponents_cmd'.tr()))]),
                        DataRow(cells: [DataCell(Text('move_through_enemy_space'.tr())), DataCell(Text('5_plus_opponents_cmd'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('long_jump'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('distance'.tr())),
                        DataColumn(label: Text('acrobatics_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('5_feet'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('10_feet'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('15_feet'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('20_feet'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('greater_than_20_feet'.tr())), DataCell(Text('plus_5_per_5_feet'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('high_jump'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('height'.tr())),
                        DataColumn(label: Text('acrobatics_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('1_foot'.tr())), DataCell(Text('4'))]),
                        DataRow(cells: [DataCell(Text('2_feet'.tr())), DataCell(Text('8'))]),
                        DataRow(cells: [DataCell(Text('3_feet'.tr())), DataCell(Text('12'))]),
                        DataRow(cells: [DataCell(Text('4_feet'.tr())), DataCell(Text('16'))]),
                        DataRow(cells: [DataCell(Text('greater_than_4_feet'.tr())), DataCell(Text('plus_4_per_foot'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('acrobatics_modifiers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('modifier'.tr())),
                        DataColumn(label: Text('dc_modifier'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('slightly_obstructed'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('severely_obstructed'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('slightly_slippery'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('severely_slippery'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('slightly_sloped'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('severely_sloped'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('slightly_unsteady'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('moderately_unsteady'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('severely_unsteady'.tr())), DataCell(Text('+10'))]),
                        DataRow(cells: [DataCell(Text('move_full_speed_narrow'.tr())), DataCell(Text('+5³'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('acrobatics_note_1'.tr()),
                  Text('acrobatics_note_2'.tr()),
                  Text('acrobatics_note_3'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("bluff".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('circumstances'.tr())),
                        DataColumn(label: Text('bluff_modifier'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('target_wants_to_believe'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('lie_is_believable'.tr())), DataCell(Text('+0'))]),
                        DataRow(cells: [DataCell(Text('lie_is_unlikely'.tr())), DataCell(Text('-5'))]),
                        DataRow(cells: [DataCell(Text('lie_is_far_fetched'.tr())), DataCell(Text('-10'))]),
                        DataRow(cells: [DataCell(Text('lie_is_impossible'.tr())), DataCell(Text('-20'))]),
                        DataRow(cells: [DataCell(Text('target_is_drunk'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('convincing_proof'.tr())), DataCell(Text('up_to_plus_10'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('feint_dc_explanation'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("climb".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('example_surface_activity'.tr())),
                        DataColumn(label: Text('climb_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('steep_slope_knotted_rope'.tr())), DataCell(Text('0'))]),
                        DataRow(cells: [DataCell(Text('rope_wall_knotted_rope'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('surface_ledges_rough_wall'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('surface_handholds_tree'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('uneven_surface_narrow_handholds'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('rough_surface_rock_brick'.tr())), DataCell(Text('25'))]),
                        DataRow(cells: [DataCell(Text('overhang_ceiling_handholds'.tr())), DataCell(Text('30'))]),
                        DataRow(cells: [DataCell(Text('perfectly_smooth_surface'.tr())), DataCell(Text('-'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('climb_modifiers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('climb_modifiers'.tr())),
                        DataColumn(label: Text('dc_modifiers'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('brace_opposite_walls'.tr())), DataCell(Text('-10'))]),
                        DataRow(cells: [DataCell(Text('brace_perpendicular_walls'.tr())), DataCell(Text('-5'))]),
                        DataRow(cells: [DataCell(Text('surface_is_slippery'.tr())), DataCell(Text('+5'))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("diplomacy".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('attitude_diplomacy_dc'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('starting_attitude'.tr())),
                        DataColumn(label: Text('diplomacy_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('hostile'.tr())), DataCell(Text('25_plus_creature_cha'.tr()))]),
                        DataRow(cells: [DataCell(Text('unfriendly'.tr())), DataCell(Text('20_plus_creature_cha'.tr()))]),
                        DataRow(cells: [DataCell(Text('indifferent'.tr())), DataCell(Text('15_plus_creature_cha'.tr()))]),
                        DataRow(cells: [DataCell(Text('friendly'.tr())), DataCell(Text('10_plus_creature_cha'.tr()))]),
                        DataRow(cells: [DataCell(Text('helpful'.tr())), DataCell(Text('0_plus_creature_cha'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('request_dc_modifiers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('request'.tr())),
                        DataColumn(label: Text('dc_modifier'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('give_simple_advice'.tr())), DataCell(Text('-5'))]),
                        DataRow(cells: [DataCell(Text('give_detailed_advice'.tr())), DataCell(Text('+0'))]),
                        DataRow(cells: [DataCell(Text('give_simple_aid'.tr())), DataCell(Text('+0'))]),
                        DataRow(cells: [DataCell(Text('reveal_unimportant_secret'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('give_lengthy_aid'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('give_dangerous_aid'.tr())), DataCell(Text('+10'))]),
                        DataRow(cells: [DataCell(Text('reveal_important_secret'.tr())), DataCell(Text('10_or_more'.tr()))]),
                        DataRow(cells: [DataCell(Text('aid_with_punishment'.tr())), DataCell(Text('15_or_more'.tr()))]),
                        DataRow(cells: [DataCell(Text('additional_requests'.tr())), DataCell(Text('5_per_request'.tr()))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("disable_device".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('disable_device_dcs'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('device'.tr())),
                        DataColumn(label: Text('time'.tr())),
                        DataColumn(label: Text('disable_device_dc_asterisk'.tr())),
                        DataColumn(label: Text('example'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('simple'.tr())), DataCell(Text('1_round'.tr())), DataCell(Text('10')), DataCell(Text('jam_lock'.tr()))]),
                        DataRow(cells: [DataCell(Text('tricky'.tr())), DataCell(Text('1d4_rounds'.tr())), DataCell(Text('15')), DataCell(Text('sabotage_wagon_wheel'.tr()))]),
                        DataRow(cells: [DataCell(Text('difficult'.tr())), DataCell(Text('2d4_rounds'.tr())), DataCell(Text('20')), DataCell(Text('disarm_trap_reset'.tr()))]),
                        DataRow(cells: [DataCell(Text('extreme'.tr())), DataCell(Text('2d4_rounds'.tr())), DataCell(Text('25')), DataCell(Text('disarm_complex_trap_sabotage'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('no_trace_note'.tr(), style: TextStyle(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("fly".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('flying_maneuvers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('flying_maneuver'.tr())),
                        DataColumn(label: Text('fly_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('move_less_half_speed'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('hover'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('turn_45_degrees'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('turn_180_degrees'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('fly_up_45_angle'.tr())), DataCell(Text('20'))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("heal".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('heal_tasks'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('task'.tr())),
                        DataColumn(label: Text('dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('first_aid'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('long_term_care'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('treat_wounds_spikes'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('treat_deadly_wounds'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('treat_poison'.tr())), DataCell(Text('poison_save_dc'.tr()))]),
                        DataRow(cells: [DataCell(Text('treat_disease'.tr())), DataCell(Text('disease_save_dc'.tr()))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("knowledge".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('knowledge_tasks'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('task'.tr())),
                        DataColumn(label: Text('knowledge_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('easy_question'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('basic_question'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('hard_question'.tr())), DataCell(Text('20+'))]),
                        DataRow(cells: [DataCell(Text('identify_auras_arcana'.tr())), DataCell(Text('arcana_15_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('identify_spell_effect_arcana'.tr())), DataCell(Text('arcana_20_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('identify_underground_hazard'.tr())), DataCell(Text('15_plus_hazard_cr'.tr()))]),
                        DataRow(cells: [DataCell(Text('identify_dangerous_construction'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('recognize_terrain_features'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('know_obscure_event'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('know_local_laws'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('identify_common_plant_animal'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('know_proper_etiquette'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('identify_planar_origin'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('recognize_deity_symbol'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('know_monster_abilities'.tr())), DataCell(Text('10_plus_monster_cr'.tr()))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("perception".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('perception_details'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('detail'.tr())),
                        DataColumn(label: Text('perception_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('hear_battle_sound'.tr())), DataCell(Text('-10'))]),
                        DataRow(cells: [DataCell(Text('notice_garbage_stench'.tr())), DataCell(Text('-10'))]),
                        DataRow(cells: [DataCell(Text('detect_smoke_smell'.tr())), DataCell(Text('0'))]),
                        DataRow(cells: [DataCell(Text('hear_conversation_details'.tr())), DataCell(Text('0'))]),
                        DataRow(cells: [DataCell(Text('notice_visible_creature'.tr())), DataCell(Text('0'))]),
                        DataRow(cells: [DataCell(Text('determine_spoiled_food'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('hear_creature_walking'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('hear_whispered_conversation'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('find_concealed_door'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('hear_key_in_lock'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('find_secret_door'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('hear_bow_drawn'.tr())), DataCell(Text('25'))]),
                        DataRow(cells: [DataCell(Text('sense_burrowing_creature'.tr())), DataCell(Text('25'))]),
                        DataRow(cells: [DataCell(Text('notice_pickpocket'.tr())), DataCell(Text('opposed_sleight_hand'.tr()))]),
                        DataRow(cells: [DataCell(Text('notice_stealth_creature'.tr())), DataCell(Text('opposed_stealth'.tr()))]),
                        DataRow(cells: [DataCell(Text('find_hidden_trap'.tr())), DataCell(Text('varies_by_trap'.tr()))]),
                        DataRow(cells: [DataCell(Text('identify_potion_taste'.tr())), DataCell(Text('15_plus_caster_level'.tr()))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('perception_modifiers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('perception_modifiers'.tr())),
                        DataColumn(label: Text('dc_modifier'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('distance_to_source'.tr())), DataCell(Text('plus_1_per_10_feet'.tr()))]),
                        DataRow(cells: [DataCell(Text('through_closed_door'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('through_wall'.tr())), DataCell(Text('plus_10_per_foot'.tr()))]),
                        DataRow(cells: [DataCell(Text('favorable_conditions_1'.tr())), DataCell(Text('-2'))]),
                        DataRow(cells: [DataCell(Text('unfavorable_conditions_1'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('terrible_conditions_2'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('creature_distracted'.tr())), DataCell(Text('+5'))]),
                        DataRow(cells: [DataCell(Text('creature_asleep'.tr())), DataCell(Text('+10'))]),
                        DataRow(cells: [DataCell(Text('creature_invisible'.tr())), DataCell(Text('+20'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('perception_note_1'.tr()),
                  Text('perception_note_2'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("ride".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ride_tasks'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('task'.tr())),
                        DataColumn(label: Text('ride_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('guide_with_knees'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('stay_in_saddle'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('fight_combat_mount'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('cover'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('soft_fall'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('leap'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('spur_mount'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('control_mount_battle'.tr())), DataCell(Text('20'))]),
                        DataRow(cells: [DataCell(Text('fast_mount_dismount'.tr())), DataCell(Text('20'))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("spellcraft".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('spellcraft_tasks'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('task'.tr())),
                        DataColumn(label: Text('spellcraft_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('identify_spell_being_cast'.tr())), DataCell(Text('spellcraft_15_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('learn_spell_spellbook'.tr())), DataCell(Text('spellcraft_15_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('prepare_spell_borrowed_book'.tr())), DataCell(Text('spellcraft_15_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('identify_magic_item_properties'.tr())), DataCell(Text('15_plus_item_caster_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('decipher_scroll'.tr())), DataCell(Text('spellcraft_20_plus_spell_level'.tr()))]),
                        DataRow(cells: [DataCell(Text('craft_magic_item'.tr())), DataCell(Text('varies_by_item'.tr()))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("survival".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('track_creatures_surface'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('surface'.tr())),
                        DataColumn(label: Text('survival_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('very_soft_ground'.tr())), DataCell(Text('5'))]),
                        DataRow(cells: [DataCell(Text('soft_ground'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('firm_ground'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('hard_ground'.tr())), DataCell(Text('20'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('tracking_modifiers'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('tracking_condition'.tr())),
                        DataColumn(label: Text('survival_dc_modifier'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('every_three_creatures'.tr())), DataCell(Text('-1'))]),
                        DataRow(cells: [DataCell(Text('size_of_creature_tracked'.tr())), DataCell(Text(''))]),
                        DataRow(cells: [DataCell(Text('size_fine'.tr())), DataCell(Text('+8'))]),
                        DataRow(cells: [DataCell(Text('size_diminutive'.tr())), DataCell(Text('+4'))]),
                        DataRow(cells: [DataCell(Text('size_tiny'.tr())), DataCell(Text('+2'))]),
                        DataRow(cells: [DataCell(Text('size_small'.tr())), DataCell(Text('+1'))]),
                        DataRow(cells: [DataCell(Text('size_medium'.tr())), DataCell(Text('+0'))]),
                        DataRow(cells: [DataCell(Text('size_large'.tr())), DataCell(Text('-1'))]),
                        DataRow(cells: [DataCell(Text('size_huge'.tr())), DataCell(Text('-2'))]),
                        DataRow(cells: [DataCell(Text('size_gargantuan'.tr())), DataCell(Text('-4'))]),
                        DataRow(cells: [DataCell(Text('size_colossal'.tr())), DataCell(Text('-8'))]),
                        DataRow(cells: [DataCell(Text('every_24_hours'.tr())), DataCell(Text('+1'))]),
                        DataRow(cells: [DataCell(Text('every_hour_rain'.tr())), DataCell(Text('+1'))]),
                        DataRow(cells: [DataCell(Text('fresh_snow'.tr())), DataCell(Text('+10'))]),
                        DataRow(cells: [DataCell(Text('poor_visibility'.tr())), DataCell(Text(''))]),
                        DataRow(cells: [DataCell(Text('overcast_moonless'.tr())), DataCell(Text('+6'))]),
                        DataRow(cells: [DataCell(Text('moonlight'.tr())), DataCell(Text('+3'))]),
                        DataRow(cells: [DataCell(Text('fog_precipitation'.tr())), DataCell(Text('+3'))]),
                        DataRow(cells: [DataCell(Text('party_hides_trail'.tr())), DataCell(Text('+5'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('tracking_note'.tr()),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("swim".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('swim_dcs_water_condition'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('water_condition'.tr())),
                        DataColumn(label: Text('swim_dc'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('calm_water'.tr())), DataCell(Text('10'))]),
                        DataRow(cells: [DataCell(Text('rough_water'.tr())), DataCell(Text('15'))]),
                        DataRow(cells: [DataCell(Text('stormy_water'.tr())), DataCell(Text('20¹'))]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('¹ You can’t take 10 on a Swim check in stormy water, even if you aren’t otherwise being threatened or distracted.', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text("wind_effects_on_flight".tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('wind_effects_flight_title'.tr(), style: TextStyle(fontWeight: FontWeight.bold)),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text('wind_force'.tr())),
                        DataColumn(label: Text('wind_speed'.tr())),
                        DataColumn(label: Text('checked_size'.tr())),
                        DataColumn(label: Text('blown_away_size'.tr())),
                        DataColumn(label: Text('fly_penalty'.tr())),
                      ],
                      rows: [
                        DataRow(cells: [DataCell(Text('wind_light'.tr())), DataCell(Text('wind_0_10_mph'.tr())), DataCell(Text('—')), DataCell(Text('—')), DataCell(Text('—'))]),
                        DataRow(cells: [DataCell(Text('wind_moderate'.tr())), DataCell(Text('wind_11_20_mph'.tr())), DataCell(Text('—')), DataCell(Text('—')), DataCell(Text('—'))]),
                        DataRow(cells: [DataCell(Text('wind_strong'.tr())), DataCell(Text('wind_21_30_mph'.tr())), DataCell(Text('wind_tiny'.tr())), DataCell(Text('—')), DataCell(Text('-2'))]),
                        DataRow(cells: [DataCell(Text('wind_severe'.tr())), DataCell(Text('wind_31_50_mph'.tr())), DataCell(Text('wind_small'.tr())), DataCell(Text('wind_tiny'.tr())), DataCell(Text('-4'))]),
                        DataRow(cells: [DataCell(Text('wind_windstorm'.tr())), DataCell(Text('wind_51_74_mph'.tr())), DataCell(Text('wind_medium'.tr())), DataCell(Text('wind_small'.tr())), DataCell(Text('-8'))]),
                        DataRow(cells: [DataCell(Text('wind_hurricane'.tr())), DataCell(Text('wind_75_174_mph'.tr())), DataCell(Text('wind_large'.tr())), DataCell(Text('wind_medium'.tr())), DataCell(Text('-12'))]),
                        DataRow(cells: [DataCell(Text('wind_tornado'.tr())), DataCell(Text('wind_175_plus_mph'.tr())), DataCell(Text('wind_huge'.tr())), DataCell(Text('wind_large'.tr())), DataCell(Text('-16'))]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // ...agrega más ExpansionTiles para otras tablas de habilidades
      ],
    );
  }
}

// ============================================
// PATHFINDER 2e TABS
// ============================================

