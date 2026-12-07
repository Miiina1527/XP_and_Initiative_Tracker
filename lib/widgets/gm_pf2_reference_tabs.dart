import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class BasicosTabPF2e extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('basic_actions'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_action_aid'.tr()),
              subtitle: Text('pf2e_action_aid_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_crawl'.tr()),
              subtitle: Text('pf2e_action_crawl_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_delay'.tr()),
              subtitle: Text('pf2e_action_delay_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_drop_prone'.tr()),
              subtitle: Text('pf2e_action_drop_prone_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_escape'.tr()),
              subtitle: Text('pf2e_action_escape_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_interact'.tr()),
              subtitle: Text('pf2e_action_interact_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_leap'.tr()),
              subtitle: Text('pf2e_action_leap_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_ready'.tr()),
              subtitle: Text('pf2e_action_ready_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_release'.tr()),
              subtitle: Text('pf2e_action_release_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_seek'.tr()),
              subtitle: Text('pf2e_action_seek_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_sense_motive'.tr()),
              subtitle: Text('pf2e_action_sense_motive_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_stand'.tr()),
              subtitle: Text('pf2e_action_stand_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_step'.tr()),
              subtitle: Text('pf2e_action_step_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_stride'.tr()),
              subtitle: Text('pf2e_action_stride_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_strike'.tr()),
              subtitle: Text('pf2e_action_strike_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_action_take_cover'.tr()),
              subtitle: Text('pf2e_action_take_cover_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('specialty_basic_actions'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_specialty_arrest_fall'.tr()),
              subtitle: Text('pf2e_specialty_arrest_fall_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_avert_gaze'.tr()),
              subtitle: Text('pf2e_specialty_avert_gaze_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_burrow'.tr()),
              subtitle: Text('pf2e_specialty_burrow_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_dismiss'.tr()),
              subtitle: Text('pf2e_specialty_dismiss_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_fly'.tr()),
              subtitle: Text('pf2e_specialty_fly_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_grab_edge'.tr()),
              subtitle: Text('pf2e_specialty_grab_edge_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_mount'.tr()),
              subtitle: Text('pf2e_specialty_mount_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_point_out'.tr()),
              subtitle: Text('pf2e_specialty_point_out_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_raise_shield'.tr()),
              subtitle: Text('pf2e_specialty_raise_shield_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_specialty_sustain'.tr()),
              subtitle: Text('pf2e_specialty_sustain_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('common_conditions'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_condition_blinded'.tr()),
              subtitle: Text('pf2e_condition_blinded_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_broken'.tr()),
              subtitle: Text('pf2e_condition_broken_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_clumsy'.tr()),
              subtitle: Text('pf2e_condition_clumsy_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_confused'.tr()),
              subtitle: Text('pf2e_condition_confused_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_controlled'.tr()),
              subtitle: Text('pf2e_condition_controlled_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_dazzled'.tr()),
              subtitle: Text('pf2e_condition_dazzled_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_deafened'.tr()),
              subtitle: Text('pf2e_condition_deafened_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_drained'.tr()),
              subtitle: Text('pf2e_condition_drained_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_encumbered'.tr()),
              subtitle: Text('pf2e_condition_encumbered_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_enfeebled'.tr()),
              subtitle: Text('pf2e_condition_enfeebled_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_fascinated'.tr()),
              subtitle: Text('pf2e_condition_fascinated_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_fatigued'.tr()),
              subtitle: Text('pf2e_condition_fatigued_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_fleeing'.tr()),
              subtitle: Text('pf2e_condition_fleeing_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_frightened'.tr()),
              subtitle: Text('pf2e_condition_frightened_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_grabbed'.tr()),
              subtitle: Text('pf2e_condition_grabbed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_immobilized'.tr()),
              subtitle: Text('pf2e_condition_immobilized_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_off_guard'.tr()),
              subtitle: Text('pf2e_condition_off_guard_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_paralyzed'.tr()),
              subtitle: Text('pf2e_condition_paralyzed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_persistent_damage'.tr()),
              subtitle: Text('pf2e_condition_persistent_damage_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_petrified'.tr()),
              subtitle: Text('pf2e_condition_petrified_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_prone'.tr()),
              subtitle: Text('pf2e_condition_prone_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_quickened'.tr()),
              subtitle: Text('pf2e_condition_quickened_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_restrained'.tr()),
              subtitle: Text('pf2e_condition_restrained_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_sickened'.tr()),
              subtitle: Text('pf2e_condition_sickened_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_slowed'.tr()),
              subtitle: Text('pf2e_condition_slowed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_stunned'.tr()),
              subtitle: Text('pf2e_condition_stunned_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_condition_stupefied'.tr()),
              subtitle: Text('pf2e_condition_stupefied_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('death_and_dying'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_death_knocked_out'.tr()),
              subtitle: Text('pf2e_death_knocked_out_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_death_dying'.tr()),
              subtitle: Text('pf2e_death_dying_desc'.tr()),
            ),
            ExpansionTile(
              title: Text('pf2e_death_recovery_checks'.tr()),
              children: [
                ListTile(
                  title: Text('pf2e_death_recovery_rule'.tr()),
                  subtitle: Text('pf2e_death_recovery_rule_desc'.tr()),
                ),
                ListTile(
                  title: Text('pf2e_death_critical_success'.tr()),
                  subtitle: Text('pf2e_death_critical_success_desc'.tr()),
                ),
                ListTile(
                  title: Text('pf2e_death_success'.tr()),
                  subtitle: Text('pf2e_death_success_desc'.tr()),
                ),
                ListTile(
                  title: Text('pf2e_death_failure'.tr()),
                  subtitle: Text('pf2e_death_failure_desc'.tr()),
                ),
                ListTile(
                  title: Text('pf2e_death_critical_failure'.tr()),
                  subtitle: Text('pf2e_death_critical_failure_desc'.tr()),
                ),
              ],
            ),
            ListTile(
              title: Text('pf2e_death_wounded'.tr()),
              subtitle: Text('pf2e_death_wounded_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_death_doomed'.tr()),
              subtitle: Text('pf2e_death_doomed_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('exploration_activities'.tr()),
          children: [
            ListTile(
              title: Text('avoid_notice'.tr()),
              subtitle: Text('avoid_notice_description'.tr()),
            ),
            ListTile(
              title: Text('defend'.tr()),
              subtitle: Text('defend_description'.tr()),
            ),
            ListTile(
              title: Text('detect_magic'.tr()),
              subtitle: Text('detect_magic_description'.tr()),
            ),
            ListTile(
              title: Text('follow_tracks'.tr()),
              subtitle: Text('follow_tracks_description'.tr()),
            ),
            ListTile(
              title: Text('investigate'.tr()),
              subtitle: Text('investigate_description'.tr()),
            ),
            ListTile(
              title: Text('refocus'.tr()),
              subtitle: Text('refocus_description'.tr()),
            ),
            ListTile(
              title: Text('scout'.tr()),
              subtitle: Text('scout_description'.tr()),
            ),
            ListTile(
              title: Text('search_exploration'.tr()),
              subtitle: Text('search_exploration_description'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('hero_points'.tr()),
          children: [
            ListTile(
              title: Text('spending_hero_points'.tr()),
              subtitle: Text('hero_point_uses'.tr()),
            ),
            ListTile(
              title: Text('gaining_hero_points'.tr()),
              subtitle: Text('hero_point_awards'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('turns_and_rounds'.tr()),
          children: [
            ListTile(
              title: Text('turn_structure'.tr()),
              subtitle: Text('turn_structure_description'.tr()),
            ),
            ListTile(
              title: Text('actions_per_turn'.tr()),
              subtitle: Text('three_actions_one_reaction'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('unconscious_rules'.tr()),
          children: [
            ListTile(
              title: Text('unconscious_condition'.tr()),
              subtitle: Text('unconscious_description_pf2e'.tr()),
            ),
            ListTile(
              title: Text('waking_up'.tr()),
              subtitle: Text('waking_up_description'.tr()),
            ),
          ],
        ),
      ],
    );
  }
}

class HabilidadesTabPF2e extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('dcs_by_level'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('level'.tr())),
                  DataColumn(label: Text('pf2e_trivial'.tr())),
                  DataColumn(label: Text('pf2e_easy'.tr())),
                  DataColumn(label: Text('pf2e_medium'.tr())),
                  DataColumn(label: Text('pf2e_hard'.tr())),
                  DataColumn(label: Text('pf2e_extreme'.tr())),
                ],
                rows: const [
                  DataRow(cells: [DataCell(Text('0')), DataCell(Text('10')), DataCell(Text('12')), DataCell(Text('14')), DataCell(Text('16')), DataCell(Text('18'))]),
                  DataRow(cells: [DataCell(Text('1')), DataCell(Text('11')), DataCell(Text('13')), DataCell(Text('15')), DataCell(Text('17')), DataCell(Text('19'))]),
                  DataRow(cells: [DataCell(Text('2')), DataCell(Text('12')), DataCell(Text('14')), DataCell(Text('16')), DataCell(Text('18')), DataCell(Text('20'))]),
                  DataRow(cells: [DataCell(Text('3')), DataCell(Text('13')), DataCell(Text('15')), DataCell(Text('17')), DataCell(Text('19')), DataCell(Text('21'))]),
                  DataRow(cells: [DataCell(Text('4')), DataCell(Text('14')), DataCell(Text('16')), DataCell(Text('18')), DataCell(Text('20')), DataCell(Text('22'))]),
                  DataRow(cells: [DataCell(Text('5')), DataCell(Text('15')), DataCell(Text('17')), DataCell(Text('19')), DataCell(Text('21')), DataCell(Text('23'))]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('creature_identification'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_creature_id_rules'.tr()),
              subtitle: Text('pf2e_creature_id_rules_desc'.tr()),
            ),
            DataTable(
              columns: [
                DataColumn(label: Text('pf2e_creature_type'.tr())),
                DataColumn(label: Text('pf2e_skill_required'.tr())),
              ],
              rows: [
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_aberration'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_animal'.tr())),
                  DataCell(Text('pf2e_skill_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_astral'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_beast'.tr())),
                  DataCell(Text('pf2e_skill_arcana_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_celestial'.tr())),
                  DataCell(Text('pf2e_skill_religion'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_construct'.tr())),
                  DataCell(Text('pf2e_skill_arcana_crafting'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_dragon'.tr())),
                  DataCell(Text('pf2e_skill_arcana'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_dream'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_elemental'.tr())),
                  DataCell(Text('pf2e_skill_arcana_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_ethereal'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_fey'.tr())),
                  DataCell(Text('pf2e_skill_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_fiend'.tr())),
                  DataCell(Text('pf2e_skill_religion'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_fungus'.tr())),
                  DataCell(Text('pf2e_skill_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_humanoid'.tr())),
                  DataCell(Text('pf2e_skill_society'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_monitor'.tr())),
                  DataCell(Text('pf2e_skill_religion'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_ooze'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_plant'.tr())),
                  DataCell(Text('pf2e_skill_nature'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_shade'.tr())),
                  DataCell(Text('pf2e_skill_religion'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_spirit'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_time'.tr())),
                  DataCell(Text('pf2e_skill_occultism'.tr())),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_creature_undead'.tr())),
                  DataCell(Text('pf2e_skill_religion'.tr())),
                ]),
              ],
            ),
          ],
        ),
        ExpansionTile(
          title: Text('detecting_creatures'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_detection_observed'.tr()),
              subtitle: Text('pf2e_detection_observed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_detection_concealed'.tr()),
              subtitle: Text('pf2e_detection_concealed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_detection_hidden'.tr()),
              subtitle: Text('pf2e_detection_hidden_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_detection_undetected'.tr()),
              subtitle: Text('pf2e_detection_undetected_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_detection_unnoticed'.tr()),
              subtitle: Text('pf2e_detection_unnoticed_desc'.tr()),
            ),
            ListTile(
              title: Text('pf2e_detection_invisible'.tr()),
              subtitle: Text('pf2e_detection_invisible_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('earn_income'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_earn_income_rules'.tr()),
              subtitle: Text('pf2e_earn_income_rules_desc'.tr()),
            ),
            DataTable(
              columns: [
                DataColumn(label: Text('pf2e_task_level'.tr())),
                DataColumn(label: Text('pf2e_dc'.tr())),
                DataColumn(label: Text('pf2e_failed'.tr())),
                DataColumn(label: Text('pf2e_trained'.tr())),
                DataColumn(label: Text('pf2e_expert'.tr())),
                DataColumn(label: Text('pf2e_master'.tr())),
                DataColumn(label: Text('pf2e_legendary'.tr())),
              ],
              rows: [
                DataRow(cells: [
                  DataCell(Text('0')),
                  DataCell(Text('14')),
                  DataCell(Text('1 cp')),
                  DataCell(Text('5 cp')),
                  DataCell(Text('5 cp')),
                  DataCell(Text('5 cp')),
                  DataCell(Text('5 cp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('1')),
                  DataCell(Text('15')),
                  DataCell(Text('2 cp')),
                  DataCell(Text('2 sp')),
                  DataCell(Text('2 sp')),
                  DataCell(Text('2 sp')),
                  DataCell(Text('2 sp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('2')),
                  DataCell(Text('16')),
                  DataCell(Text('4 cp')),
                  DataCell(Text('3 sp')),
                  DataCell(Text('3 sp')),
                  DataCell(Text('3 sp')),
                  DataCell(Text('3 sp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('3')),
                  DataCell(Text('18')),
                  DataCell(Text('8 cp')),
                  DataCell(Text('5 sp')),
                  DataCell(Text('5 sp')),
                  DataCell(Text('5 sp')),
                  DataCell(Text('5 sp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('4')),
                  DataCell(Text('19')),
                  DataCell(Text('1 sp')),
                  DataCell(Text('7 sp')),
                  DataCell(Text('8 sp')),
                  DataCell(Text('8 sp')),
                  DataCell(Text('8 sp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('5')),
                  DataCell(Text('20')),
                  DataCell(Text('2 sp')),
                  DataCell(Text('9 sp')),
                  DataCell(Text('1 gp')),
                  DataCell(Text('1 gp')),
                  DataCell(Text('1 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('6')),
                  DataCell(Text('22')),
                  DataCell(Text('3 sp')),
                  DataCell(Text('1 gp, 5 sp')),
                  DataCell(Text('2 gp')),
                  DataCell(Text('2 gp')),
                  DataCell(Text('2 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('7')),
                  DataCell(Text('23')),
                  DataCell(Text('4 sp')),
                  DataCell(Text('2 gp')),
                  DataCell(Text('2 gp, 5 sp')),
                  DataCell(Text('2 gp, 5 sp')),
                  DataCell(Text('2 gp, 5 sp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('8')),
                  DataCell(Text('24')),
                  DataCell(Text('5 sp')),
                  DataCell(Text('2 gp, 5 sp')),
                  DataCell(Text('3 gp')),
                  DataCell(Text('3 gp')),
                  DataCell(Text('3 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('9')),
                  DataCell(Text('26')),
                  DataCell(Text('6 sp')),
                  DataCell(Text('3 gp')),
                  DataCell(Text('4 gp')),
                  DataCell(Text('4 gp')),
                  DataCell(Text('4 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('10')),
                  DataCell(Text('27')),
                  DataCell(Text('7 sp')),
                  DataCell(Text('4 gp')),
                  DataCell(Text('5 gp')),
                  DataCell(Text('6 gp')),
                  DataCell(Text('6 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('11')),
                  DataCell(Text('28')),
                  DataCell(Text('8 sp')),
                  DataCell(Text('5 gp')),
                  DataCell(Text('6 gp')),
                  DataCell(Text('8 gp')),
                  DataCell(Text('8 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('12')),
                  DataCell(Text('30')),
                  DataCell(Text('9 sp')),
                  DataCell(Text('6 gp')),
                  DataCell(Text('8 gp')),
                  DataCell(Text('10 gp')),
                  DataCell(Text('10 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('13')),
                  DataCell(Text('31')),
                  DataCell(Text('1 gp')),
                  DataCell(Text('7 gp')),
                  DataCell(Text('10 gp')),
                  DataCell(Text('15 gp')),
                  DataCell(Text('15 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('14')),
                  DataCell(Text('32')),
                  DataCell(Text('1 gp, 5 sp')),
                  DataCell(Text('8 gp')),
                  DataCell(Text('15 gp')),
                  DataCell(Text('20 gp')),
                  DataCell(Text('20 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('15')),
                  DataCell(Text('34')),
                  DataCell(Text('2 gp')),
                  DataCell(Text('10 gp')),
                  DataCell(Text('20 gp')),
                  DataCell(Text('28 gp')),
                  DataCell(Text('28 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('16')),
                  DataCell(Text('35')),
                  DataCell(Text('2 gp, 5 sp')),
                  DataCell(Text('13 gp')),
                  DataCell(Text('25 gp')),
                  DataCell(Text('36 gp')),
                  DataCell(Text('40 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('17')),
                  DataCell(Text('36')),
                  DataCell(Text('3 gp')),
                  DataCell(Text('15 gp')),
                  DataCell(Text('30 gp')),
                  DataCell(Text('45 gp')),
                  DataCell(Text('55 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('18')),
                  DataCell(Text('38')),
                  DataCell(Text('4 gp')),
                  DataCell(Text('20 gp')),
                  DataCell(Text('45 gp')),
                  DataCell(Text('70 gp')),
                  DataCell(Text('90 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('19')),
                  DataCell(Text('39')),
                  DataCell(Text('6 gp')),
                  DataCell(Text('30 gp')),
                  DataCell(Text('60 gp')),
                  DataCell(Text('100 gp')),
                  DataCell(Text('130 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('20')),
                  DataCell(Text('40')),
                  DataCell(Text('8 gp')),
                  DataCell(Text('40 gp')),
                  DataCell(Text('75 gp')),
                  DataCell(Text('150 gp')),
                  DataCell(Text('200 gp')),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_critical_success'.tr())),
                  DataCell(Text('—')),
                  DataCell(Text('—')),
                  DataCell(Text('50 gp')),
                  DataCell(Text('90 gp')),
                  DataCell(Text('175 gp')),
                  DataCell(Text('300 gp')),
                ]),
              ],
            ),
          ],
        ),
        ExpansionTile(
          title: Text('skill_actions'.tr()),
          children: [
            ListTile(
              title: Text('climb_action'.tr()),
              subtitle: Text('climb_dc_description'.tr()),
            ),
            ListTile(
              title: Text('demoralize_action'.tr()),
              subtitle: Text('demoralize_description'.tr()),
            ),
            ListTile(
              title: Text('grapple_action'.tr()),
              subtitle: Text('grapple_description_pf2e'.tr()),
            ),
            ListTile(
              title: Text('hide_action'.tr()),
              subtitle: Text('hide_description'.tr()),
            ),
            ListTile(
              title: Text('sneak_action'.tr()),
              subtitle: Text('sneak_description'.tr()),
            ),
            ListTile(
              title: Text('trip_action'.tr()),
              subtitle: Text('trip_description_pf2e'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('treat_wounds'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_treat_wounds_rules'.tr()),
              subtitle: Text('pf2e_treat_wounds_rules_desc'.tr()),
            ),
            DataTable(
              columns: [
                DataColumn(label: Text('pf2e_proficiency'.tr())),
                DataColumn(label: Text('pf2e_dc'.tr())),
                DataColumn(label: Text('pf2e_success_healing'.tr())),
                DataColumn(label: Text('pf2e_critical_healing'.tr())),
              ],
              rows: [
                DataRow(cells: [
                  DataCell(Text('pf2e_trained'.tr())),
                  DataCell(Text('15')),
                  DataCell(Text('2d8')),
                  DataCell(Text('4d8')),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_expert*'.tr())),
                  DataCell(Text('20')),
                  DataCell(Text('2d8+10')),
                  DataCell(Text('4d8+10')),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_master*'.tr())),
                  DataCell(Text('30')),
                  DataCell(Text('2d8+30')),
                  DataCell(Text('4d8+30')),
                ]),
                DataRow(cells: [
                  DataCell(Text('pf2e_legendary*'.tr())),
                  DataCell(Text('40')),
                  DataCell(Text('2d8+50')),
                  DataCell(Text('4d8+50')),
                ]),
              ],
            ),
            ListTile(
              title: Text('pf2e_treat_wounds_note'.tr()),
              subtitle: Text('pf2e_treat_wounds_note_desc'.tr()),
            ),
          ],
        ),
      ],
    );
  }
}

class AmbienteTabPF2e extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('pf2e_cover'.tr()),
          children: [
            ListTile(
              title: Text('lesser_cover'.tr()),
              subtitle: Text('lesser_cover_desc'.tr()),
            ),
            ListTile(
              title: Text('greater_cover'.tr()),
              subtitle: Text('greater_cover_desc'.tr()),
            ),
            ListTile(
              title: Text('standard_cover'.tr()),
              subtitle: Text('standard_cover_desc'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('environmental_damage'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_category'.tr())),
                  DataColumn(label: Text('pf2e_damage'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_minor'.tr())),
                    DataCell(Text('1d6-2d6')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_moderate'.tr())),
                    DataCell(Text('4d6-6d6')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_major'.tr())),
                    DataCell(Text('8d6-12d6')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_massive'.tr())),
                    DataCell(Text('16d6-24d6')),
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('falling_damage'.tr()),
          children: [
            ListTile(
              title: Text('falling_distance'.tr()),
              subtitle: Text('falling_damage_formula'.tr()),
            ),
            ListTile(
              title: Text('maximum_falling_damage'.tr()),
              subtitle: Text('falling_damage_cap'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('force_open'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_structure'.tr())),
                  DataColumn(label: Text('pf2e_force_open_dc'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_stuck_door_window'.tr())),
                    DataCell(Text('15')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_exceptionally_stuck'.tr())),
                    DataCell(Text('20')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_lift_wooden_portcullis'.tr())),
                    DataCell(Text('20')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_lift_iron_portcullis'.tr())),
                    DataCell(Text('30')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_bend_metal_bars'.tr())),
                    DataCell(Text('30')),
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('structures'.tr()),
          children: [
            // Doors, Gates, and Walls
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_doors_gates_walls'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_door'.tr())),
                  DataColumn(label: Text('pf2e_climb_dc'.tr())),
                  DataColumn(label: Text('pf2e_hardness_hp_bt'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_wood'.tr())),
                    DataCell(Text('20')),
                    DataCell(Text('10, 40 (20)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_stone'.tr())),
                    DataCell(Text('30')),
                    DataCell(Text('14, 56 (28)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_reinforced_wood'.tr())),
                    DataCell(Text('15')),
                    DataCell(Text('15, 60 (30)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_iron'.tr())),
                    DataCell(Text('30')),
                    DataCell(Text('18, 72 (36)')),
                  ]),
                ],
              ),
            ),
            // Walls
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_wall'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_wall'.tr())),
                  DataColumn(label: Text('pf2e_climb_dc'.tr())),
                  DataColumn(label: Text('pf2e_hardness_hp_bt'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_crumbling_masonry'.tr())),
                    DataCell(Text('15')),
                    DataCell(Text('10, 40 (20)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_wooden_slats'.tr())),
                    DataCell(Text('15')),
                    DataCell(Text('10, 40 (20)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_masonry'.tr())),
                    DataCell(Text('20')),
                    DataCell(Text('14, 56 (28)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_hewn_stone'.tr())),
                    DataCell(Text('30')),
                    DataCell(Text('14, 56 (28)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_iron'.tr())),
                    DataCell(Text('40')),
                    DataCell(Text('18, 72 (36)')),
                  ]),
                ],
              ),
            ),
            // Portcullis
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_portcullis'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_portcullis'.tr())),
                  DataColumn(label: Text('pf2e_climb_dc'.tr())),
                  DataColumn(label: Text('pf2e_hardness_hp_bt'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_wood'.tr())),
                    DataCell(Text('10')),
                    DataCell(Text('10, 40 (20)')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_iron'.tr())),
                    DataCell(Text('10')),
                    DataCell(Text('18, 72 (36)')),
                  ]),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('temperature'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_category'.tr())),
                  DataColumn(label: Text('pf2e_temperature'.tr())),
                  DataColumn(label: Text('pf2e_fatigue'.tr())),
                  DataColumn(label: Text('pf2e_damage'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('pf2e_incredible_cold'.tr())),
                    DataCell(Text('-30°F (-62°C)')),
                    DataCell(Text('pf2e_2_hours'.tr())),
                    DataCell(Text('pf2e_moderate_cold_minute'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_extreme_cold'.tr())),
                    DataCell(Text('-79°F to -21°F (-61°C to -29°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_minor_cold_10min'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_severe_cold'.tr())),
                    DataCell(Text('-20°F to 12°F (-28°C to -11°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_minor_cold_hour'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_mild_cold'.tr())),
                    DataCell(Text('13°F to 32°F (-10°C to 0°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_none'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_normal'.tr())),
                    DataCell(Text('33°F to 94°F (1°C to 34°C)')),
                    DataCell(Text('pf2e_8_hours'.tr())),
                    DataCell(Text('pf2e_none'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_mild_heat'.tr())),
                    DataCell(Text('95°F to 104°F (35°C to 40°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_none'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_severe_heat'.tr())),
                    DataCell(Text('105°F to 114°F (41°C to 45°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_minor_fire_hour'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_extreme_heat'.tr())),
                    DataCell(Text('115°F to 139°F (46°C to 59°C)')),
                    DataCell(Text('pf2e_4_hours'.tr())),
                    DataCell(Text('pf2e_minor_fire_10min'.tr())),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('pf2e_incredible_heat'.tr())),
                    DataCell(Text('140°F+ (60°C+)')),
                    DataCell(Text('pf2e_2_hours'.tr())),
                    DataCell(Text('pf2e_moderate_fire_minute'.tr())),
                  ]),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('pf2e_temperature_note'.tr(), 
                style: TextStyle(fontStyle: FontStyle.italic)),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('terrain'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Difficult Terrain
                  ListTile(
                    title: Text('pf2e_difficult_terrain'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_difficult_terrain_desc'.tr()),
                  ),
                  // Greater Difficult Terrain
                  ListTile(
                    title: Text('pf2e_greater_difficult_terrain'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_greater_difficult_terrain_desc'.tr()),
                  ),
                  // Hazardous Terrain
                  ListTile(
                    title: Text('pf2e_hazardous_terrain'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_hazardous_terrain_desc'.tr()),
                  ),
                  // Narrow Surface
                  ListTile(
                    title: Text('pf2e_narrow_surface'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_narrow_surface_desc'.tr()),
                  ),
                  // Uneven Ground
                  ListTile(
                    title: Text('pf2e_uneven_ground'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_uneven_ground_desc'.tr()),
                  ),
                  // Incline
                  ListTile(
                    title: Text('pf2e_incline'.tr(), 
                      style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('pf2e_incline_desc'.tr()),
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('travel_speed'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DataTable(
                columns: [
                  DataColumn(label: Text('pf2e_speed'.tr())),
                  DataColumn(label: Text('pf2e_feet_per_minute'.tr())),
                  DataColumn(label: Text('pf2e_miles_per_hour'.tr())),
                  DataColumn(label: Text('pf2e_miles_per_day'.tr())),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text('10')),
                    DataCell(Text('100')),
                    DataCell(Text('1')),
                    DataCell(Text('8')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('15')),
                    DataCell(Text('150')),
                    DataCell(Text('1-1/2')),
                    DataCell(Text('12')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('20')),
                    DataCell(Text('200')),
                    DataCell(Text('2')),
                    DataCell(Text('16')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('25')),
                    DataCell(Text('250')),
                    DataCell(Text('2-1/2')),
                    DataCell(Text('20')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('30')),
                    DataCell(Text('300')),
                    DataCell(Text('3')),
                    DataCell(Text('24')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('35')),
                    DataCell(Text('350')),
                    DataCell(Text('3-1/2')),
                    DataCell(Text('28')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('40')),
                    DataCell(Text('400')),
                    DataCell(Text('4')),
                    DataCell(Text('32')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('50')),
                    DataCell(Text('500')),
                    DataCell(Text('5')),
                    DataCell(Text('40')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('60')),
                    DataCell(Text('600')),
                    DataCell(Text('6')),
                    DataCell(Text('48')),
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

class GMTabPF2e extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('encounter_budget'.tr()),
          children: [
            // Encounter Budget Table
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_encounter_budget'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_threat'.tr())),
                    DataColumn(label: Text('pf2e_xp_budget'.tr())),
                    DataColumn(label: Text('pf2e_character_adjustment'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('pf2e_encounter_trivial'.tr())),
                      DataCell(Text('40 or less')),
                      DataCell(Text('10 or less')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_encounter_low'.tr())),
                      DataCell(Text('60')),
                      DataCell(Text('15')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_encounter_moderate'.tr())),
                      DataCell(Text('80')),
                      DataCell(Text('20')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_encounter_severe'.tr())),
                      DataCell(Text('120')),
                      DataCell(Text('30')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_encounter_extreme'.tr())),
                      DataCell(Text('160')),
                      DataCell(Text('40')),
                    ]),
                  ],
                ),
              ),
            ),
            
            // Creature XP and Role Table
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_creature_xp_role'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_creature_level'.tr())),
                    DataColumn(label: Text('pf2e_xp'.tr())),
                    DataColumn(label: Text('pf2e_suggested_role'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('Party Level -4')),
                      DataCell(Text('10')),
                      DataCell(Text('pf2e_low_threat_lackey'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -3')),
                      DataCell(Text('15')),
                      DataCell(Text('pf2e_low_moderate_threat_lackey'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -2')),
                      DataCell(Text('20')),
                      DataCell(Text('pf2e_any_lackey_standard'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -1')),
                      DataCell(Text('30')),
                      DataCell(Text('pf2e_any_standard_creature'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level')),
                      DataCell(Text('40')),
                      DataCell(Text('pf2e_any_standard_moderate_boss'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level +1')),
                      DataCell(Text('60')),
                      DataCell(Text('pf2e_low_moderate_threat_boss'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level +2')),
                      DataCell(Text('80')),
                      DataCell(Text('pf2e_moderate_severe_threat_boss'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level +3')),
                      DataCell(Text('120')),
                      DataCell(Text('pf2e_severe_extreme_threat_boss'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level +4')),
                      DataCell(Text('160')),
                      DataCell(Text('pf2e_extreme_threat_solo_boss'.tr())),
                    ]),
                  ],
                ),
              ),
            ),
            
            // Hazard XP Table
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_hazard_xp'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_level'.tr())),
                    DataColumn(label: Text('pf2e_simple_hazard'.tr())),
                    DataColumn(label: Text('pf2e_complex_hazard'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('Party Level -4')),
                      DataCell(Text('2 XP')),
                      DataCell(Text('10 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -3')),
                      DataCell(Text('3 XP')),
                      DataCell(Text('15 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -2')),
                      DataCell(Text('4 XP')),
                      DataCell(Text('20 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party Level -1')),
                      DataCell(Text('6 XP')),
                      DataCell(Text('30 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level')),
                      DataCell(Text('8 XP')),
                      DataCell(Text('40 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level +1')),
                      DataCell(Text('12 XP')),
                      DataCell(Text('60 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level +2')),
                      DataCell(Text('16 XP')),
                      DataCell(Text('80 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level +3')),
                      DataCell(Text('24 XP')),
                      DataCell(Text('120 XP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('Party level +4')),
                      DataCell(Text('30 XP')),
                      DataCell(Text('150 XP')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('creature_numbers'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_level'.tr())),
                    DataColumn(label: Text('pf2e_skill'.tr())),
                    DataColumn(label: Text('pf2e_ac'.tr())),
                    DataColumn(label: Text('pf2e_saves_high'.tr())),
                    DataColumn(label: Text('pf2e_saves_medium'.tr())),
                    DataColumn(label: Text('pf2e_saves_low'.tr())),
                    DataColumn(label: Text('pf2e_hp'.tr())),
                    DataColumn(label: Text('pf2e_strike'.tr())),
                    DataColumn(label: Text('pf2e_spell_dc_attack'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('-1')),
                      DataCell(Text('+5')),
                      DataCell(Text('15')),
                      DataCell(Text('+8')),
                      DataCell(Text('+5')),
                      DataCell(Text('+2')),
                      DataCell(Text('9')),
                      DataCell(Text('+8 for 1d4+1')),
                      DataCell(Text('16/+6')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('0')),
                      DataCell(Text('+6')),
                      DataCell(Text('16')),
                      DataCell(Text('+9')),
                      DataCell(Text('+6')),
                      DataCell(Text('+3')),
                      DataCell(Text('18')),
                      DataCell(Text('+8 for 1d6+2')),
                      DataCell(Text('16/+6')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('+7')),
                      DataCell(Text('16')),
                      DataCell(Text('+10')),
                      DataCell(Text('+7')),
                      DataCell(Text('+4')),
                      DataCell(Text('25')),
                      DataCell(Text('+9 for 1d6+3')),
                      DataCell(Text('17/+9')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('+8')),
                      DataCell(Text('18')),
                      DataCell(Text('+11')),
                      DataCell(Text('+8')),
                      DataCell(Text('+5')),
                      DataCell(Text('38')),
                      DataCell(Text('+11 for 1d10+4')),
                      DataCell(Text('18/+10')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('+10')),
                      DataCell(Text('19')),
                      DataCell(Text('+12')),
                      DataCell(Text('+9')),
                      DataCell(Text('+6')),
                      DataCell(Text('55')),
                      DataCell(Text('+12 for 1d10+6')),
                      DataCell(Text('20/+12')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('+12')),
                      DataCell(Text('21')),
                      DataCell(Text('+14')),
                      DataCell(Text('+11')),
                      DataCell(Text('+8')),
                      DataCell(Text('75')),
                      DataCell(Text('+14 for 2d8+5')),
                      DataCell(Text('21/+13')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('+13')),
                      DataCell(Text('22')),
                      DataCell(Text('+15')),
                      DataCell(Text('+12')),
                      DataCell(Text('+9')),
                      DataCell(Text('95')),
                      DataCell(Text('+15 for 2d8+7')),
                      DataCell(Text('22/+14')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('+15')),
                      DataCell(Text('24')),
                      DataCell(Text('+17')),
                      DataCell(Text('+14')),
                      DataCell(Text('+11')),
                      DataCell(Text('120')),
                      DataCell(Text('+17 for 2d8+9')),
                      DataCell(Text('24/+16')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('+17')),
                      DataCell(Text('25')),
                      DataCell(Text('+18')),
                      DataCell(Text('+15')),
                      DataCell(Text('+12')),
                      DataCell(Text('145')),
                      DataCell(Text('+18 for 2d10+9')),
                      DataCell(Text('25/+17')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('+18')),
                      DataCell(Text('27')),
                      DataCell(Text('+19')),
                      DataCell(Text('+16')),
                      DataCell(Text('+13')),
                      DataCell(Text('170')),
                      DataCell(Text('+20 for 2d10+11')),
                      DataCell(Text('26/+18')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('+20')),
                      DataCell(Text('28')),
                      DataCell(Text('+21')),
                      DataCell(Text('+18')),
                      DataCell(Text('+15')),
                      DataCell(Text('195')),
                      DataCell(Text('+21 for 2d10+13')),
                      DataCell(Text('28/+20')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('+22')),
                      DataCell(Text('30')),
                      DataCell(Text('+22')),
                      DataCell(Text('+19')),
                      DataCell(Text('+16')),
                      DataCell(Text('220')),
                      DataCell(Text('+23 for 2d12+13')),
                      DataCell(Text('29/+21')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('11')),
                      DataCell(Text('+23')),
                      DataCell(Text('31')),
                      DataCell(Text('+24')),
                      DataCell(Text('+21')),
                      DataCell(Text('+18')),
                      DataCell(Text('245')),
                      DataCell(Text('+24 for 2d12+15')),
                      DataCell(Text('30/+22')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('12')),
                      DataCell(Text('+25')),
                      DataCell(Text('33')),
                      DataCell(Text('+25')),
                      DataCell(Text('+22')),
                      DataCell(Text('+19')),
                      DataCell(Text('270')),
                      DataCell(Text('+26 for 3d10+14')),
                      DataCell(Text('32/+24')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('13')),
                      DataCell(Text('+27')),
                      DataCell(Text('34')),
                      DataCell(Text('+26')),
                      DataCell(Text('+23')),
                      DataCell(Text('+20')),
                      DataCell(Text('295')),
                      DataCell(Text('+27 for 3d10+16')),
                      DataCell(Text('33/+25')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('14')),
                      DataCell(Text('+28')),
                      DataCell(Text('36')),
                      DataCell(Text('+28')),
                      DataCell(Text('+25')),
                      DataCell(Text('+22')),
                      DataCell(Text('320')),
                      DataCell(Text('+29 for 3d10+18')),
                      DataCell(Text('34/+26')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('15')),
                      DataCell(Text('+30')),
                      DataCell(Text('37')),
                      DataCell(Text('+29')),
                      DataCell(Text('+26')),
                      DataCell(Text('+23')),
                      DataCell(Text('345')),
                      DataCell(Text('+30 for 3d12+17')),
                      DataCell(Text('36/+28')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('16')),
                      DataCell(Text('+32')),
                      DataCell(Text('39')),
                      DataCell(Text('+30')),
                      DataCell(Text('+28')),
                      DataCell(Text('+25')),
                      DataCell(Text('370')),
                      DataCell(Text('+32 for 3d12+18')),
                      DataCell(Text('37/+29')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('17')),
                      DataCell(Text('+33')),
                      DataCell(Text('40')),
                      DataCell(Text('+32')),
                      DataCell(Text('+29')),
                      DataCell(Text('+26')),
                      DataCell(Text('395')),
                      DataCell(Text('+33 for 3d12+19')),
                      DataCell(Text('38/+30')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('18')),
                      DataCell(Text('+35')),
                      DataCell(Text('42')),
                      DataCell(Text('+33')),
                      DataCell(Text('+30')),
                      DataCell(Text('+27')),
                      DataCell(Text('420')),
                      DataCell(Text('+35 for 3d12+20')),
                      DataCell(Text('40/+32')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('19')),
                      DataCell(Text('+37')),
                      DataCell(Text('43')),
                      DataCell(Text('+35')),
                      DataCell(Text('+32')),
                      DataCell(Text('+29')),
                      DataCell(Text('445')),
                      DataCell(Text('+36 for 4d10+20')),
                      DataCell(Text('41/+33')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('20')),
                      DataCell(Text('+38')),
                      DataCell(Text('45')),
                      DataCell(Text('+36')),
                      DataCell(Text('+33')),
                      DataCell(Text('+30')),
                      DataCell(Text('470')),
                      DataCell(Text('+38 for 4d10+22')),
                      DataCell(Text('42/+34')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('hazard_numbers'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_hazard_numbers_desc'.tr(), 
                style: TextStyle(fontStyle: FontStyle.italic)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_level'.tr())),
                    DataColumn(label: Text('pf2e_stealth_disable_dc'.tr())),
                    DataColumn(label: Text('pf2e_ac'.tr())),
                    DataColumn(label: Text('pf2e_saves_high'.tr())),
                    DataColumn(label: Text('pf2e_saves_low'.tr())),
                    DataColumn(label: Text('pf2e_hazard_hardness_hp_bt'.tr())),
                    DataColumn(label: Text('pf2e_hazard_attack'.tr())),
                    DataColumn(label: Text('pf2e_damage'.tr())),
                    DataColumn(label: Text('pf2e_hazard_dc'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('-1')),
                      DataCell(Text('15/18')),
                      DataCell(Text('15')),
                      DataCell(Text('+3')),
                      DataCell(Text('+2')),
                      DataCell(Text('3, 12 (6)')),
                      DataCell(Text('+10')),
                      DataCell(Text('2d4+1')),
                      DataCell(Text('16/19')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('0')),
                      DataCell(Text('16/19')),
                      DataCell(Text('16')),
                      DataCell(Text('+9')),
                      DataCell(Text('+3')),
                      DataCell(Text('4, 16 (8)')),
                      DataCell(Text('+11')),
                      DataCell(Text('2d6+3')),
                      DataCell(Text('16/19')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('17/20')),
                      DataCell(Text('16')),
                      DataCell(Text('+10')),
                      DataCell(Text('+4')),
                      DataCell(Text('6, 24 (12)')),
                      DataCell(Text('+13')),
                      DataCell(Text('2d6+5')),
                      DataCell(Text('17/20')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('18/21')),
                      DataCell(Text('18')),
                      DataCell(Text('+11')),
                      DataCell(Text('+5')),
                      DataCell(Text('8, 32 (16)')),
                      DataCell(Text('+14')),
                      DataCell(Text('2d10+7')),
                      DataCell(Text('18/22')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('20/23')),
                      DataCell(Text('19')),
                      DataCell(Text('+12')),
                      DataCell(Text('+6')),
                      DataCell(Text('11, 44 (22)')),
                      DataCell(Text('+16')),
                      DataCell(Text('2d10+13')),
                      DataCell(Text('20/23')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('22/25')),
                      DataCell(Text('21')),
                      DataCell(Text('+14')),
                      DataCell(Text('+8')),
                      DataCell(Text('12, 48 (24)')),
                      DataCell(Text('+17')),
                      DataCell(Text('4d8+10')),
                      DataCell(Text('21/25')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('23/26')),
                      DataCell(Text('22')),
                      DataCell(Text('+15')),
                      DataCell(Text('+9')),
                      DataCell(Text('13, 52 (26)')),
                      DataCell(Text('+19')),
                      DataCell(Text('4d8+14')),
                      DataCell(Text('22/26')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('25/28')),
                      DataCell(Text('24')),
                      DataCell(Text('+17')),
                      DataCell(Text('+11')),
                      DataCell(Text('14, 56 (28)')),
                      DataCell(Text('+20')),
                      DataCell(Text('4d8+18')),
                      DataCell(Text('24/27')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('27/30')),
                      DataCell(Text('25')),
                      DataCell(Text('+18')),
                      DataCell(Text('+12')),
                      DataCell(Text('15, 60 (30)')),
                      DataCell(Text('+22')),
                      DataCell(Text('4d10+18')),
                      DataCell(Text('25/29')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('28/31')),
                      DataCell(Text('27')),
                      DataCell(Text('+19')),
                      DataCell(Text('+13')),
                      DataCell(Text('16, 64 (32)')),
                      DataCell(Text('+23')),
                      DataCell(Text('4d10+22')),
                      DataCell(Text('26/30')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('30/33')),
                      DataCell(Text('29')),
                      DataCell(Text('+21')),
                      DataCell(Text('+15')),
                      DataCell(Text('17, 68 (34)')),
                      DataCell(Text('+25')),
                      DataCell(Text('4d10+26')),
                      DataCell(Text('28/32')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('32/35')),
                      DataCell(Text('30')),
                      DataCell(Text('+22')),
                      DataCell(Text('+16')),
                      DataCell(Text('18, 72 (36)')),
                      DataCell(Text('+26')),
                      DataCell(Text('4d12+26')),
                      DataCell(Text('29/33')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('11')),
                      DataCell(Text('33/36')),
                      DataCell(Text('31')),
                      DataCell(Text('+24')),
                      DataCell(Text('+18')),
                      DataCell(Text('20, 80 (40)')),
                      DataCell(Text('+28')),
                      DataCell(Text('4d12+30')),
                      DataCell(Text('30/34')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('12')),
                      DataCell(Text('35/38')),
                      DataCell(Text('33')),
                      DataCell(Text('+25')),
                      DataCell(Text('+19')),
                      DataCell(Text('21, 84 (42)')),
                      DataCell(Text('+29')),
                      DataCell(Text('6d10+27')),
                      DataCell(Text('32/36')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('13')),
                      DataCell(Text('37/40')),
                      DataCell(Text('34')),
                      DataCell(Text('+26')),
                      DataCell(Text('+20')),
                      DataCell(Text('22, 88 (44)')),
                      DataCell(Text('+31')),
                      DataCell(Text('6d10+31')),
                      DataCell(Text('33/37')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('14')),
                      DataCell(Text('38/41')),
                      DataCell(Text('36')),
                      DataCell(Text('+28')),
                      DataCell(Text('+22')),
                      DataCell(Text('23, 92 (46)')),
                      DataCell(Text('+32')),
                      DataCell(Text('6d10+35')),
                      DataCell(Text('34/39')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('15')),
                      DataCell(Text('40/43')),
                      DataCell(Text('37')),
                      DataCell(Text('+29')),
                      DataCell(Text('+23')),
                      DataCell(Text('24, 96 (48)')),
                      DataCell(Text('+34')),
                      DataCell(Text('6d12+33')),
                      DataCell(Text('36/40')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('16')),
                      DataCell(Text('42/45')),
                      DataCell(Text('39')),
                      DataCell(Text('+30')),
                      DataCell(Text('+25')),
                      DataCell(Text('26, 104 (52)')),
                      DataCell(Text('+35')),
                      DataCell(Text('6d12+35')),
                      DataCell(Text('37/41')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('17')),
                      DataCell(Text('43/46')),
                      DataCell(Text('40')),
                      DataCell(Text('+32')),
                      DataCell(Text('+26')),
                      DataCell(Text('28, 112 (56)')),
                      DataCell(Text('+37')),
                      DataCell(Text('6d12+37')),
                      DataCell(Text('38/43')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('18')),
                      DataCell(Text('45/48')),
                      DataCell(Text('42')),
                      DataCell(Text('+33')),
                      DataCell(Text('+27')),
                      DataCell(Text('30, 120 (60)')),
                      DataCell(Text('+38')),
                      DataCell(Text('6d12+41')),
                      DataCell(Text('40/44')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('19')),
                      DataCell(Text('47/50')),
                      DataCell(Text('43')),
                      DataCell(Text('+35')),
                      DataCell(Text('+29')),
                      DataCell(Text('32, 128 (64)')),
                      DataCell(Text('+40')),
                      DataCell(Text('8d10+40')),
                      DataCell(Text('41/46')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('20')),
                      DataCell(Text('48/51')),
                      DataCell(Text('45')),
                      DataCell(Text('+36')),
                      DataCell(Text('+30')),
                      DataCell(Text('34, 136 (68)')),
                      DataCell(Text('+41')),
                      DataCell(Text('8d10+44')),
                      DataCell(Text('42/47')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('reputation'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_type'.tr())),
                    DataColumn(label: Text('pf2e_minor'.tr())),
                    DataColumn(label: Text('pf2e_moderate'.tr())),
                    DataColumn(label: Text('pf2e_major'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('pf2e_favor'.tr())),
                      DataCell(Text('+1 RP')),
                      DataCell(Text('+2 RP')),
                      DataCell(Text('+5 RP')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_disservice'.tr())),
                      DataCell(Text('-1 RP')),
                      DataCell(Text('-2 RP')),
                      DataCell(Text('-5 RP or more')),
                    ]),
                  ],
                ),
              ),
            ),
            
            // Reputation Scale Table
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_reputation_scale'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_reputation_status'.tr())),
                    DataColumn(label: Text('pf2e_reputation_points'.tr())),
                    DataColumn(label: Text('pf2e_raised_by'.tr())),
                    DataColumn(label: Text('pf2e_lowered_by'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('pf2e_revered'.tr())),
                      DataCell(Text('30 to 50')),
                      DataCell(Text('pf2e_major_favor'.tr())),
                      DataCell(Text('pf2e_moderate_major_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_admired'.tr())),
                      DataCell(Text('15 to 29')),
                      DataCell(Text('pf2e_major_favor'.tr())),
                      DataCell(Text('pf2e_any_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_liked'.tr())),
                      DataCell(Text('5 to 14')),
                      DataCell(Text('pf2e_moderate_major_favor'.tr())),
                      DataCell(Text('pf2e_any_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_ignored'.tr())),
                      DataCell(Text('-4 to 4')),
                      DataCell(Text('pf2e_any_favor'.tr())),
                      DataCell(Text('pf2e_any_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_disliked'.tr())),
                      DataCell(Text('-5 to -14')),
                      DataCell(Text('pf2e_any_favor'.tr())),
                      DataCell(Text('pf2e_moderate_major_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_hated'.tr())),
                      DataCell(Text('-15 to -29')),
                      DataCell(Text('pf2e_any_favor'.tr())),
                      DataCell(Text('pf2e_major_disservice'.tr())),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_hunted'.tr())),
                      DataCell(Text('-30 to -50')),
                      DataCell(Text('pf2e_moderate_major_favor'.tr())),
                      DataCell(Text('pf2e_major_disservice'.tr())),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('treasure_by_encounter'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_level'.tr())),
                    DataColumn(label: Text('pf2e_total_treasure_per_level'.tr())),
                    DataColumn(label: Text('pf2e_encounter_low'.tr())),
                    DataColumn(label: Text('pf2e_encounter_moderate'.tr())),
                    DataColumn(label: Text('pf2e_encounter_severe'.tr())),
                    DataColumn(label: Text('pf2e_encounter_extreme'.tr())),
                    DataColumn(label: Text('pf2e_extra_treasure'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('175 gp')),
                      DataCell(Text('13 gp')),
                      DataCell(Text('18 gp')),
                      DataCell(Text('26 gp')),
                      DataCell(Text('35 gp')),
                      DataCell(Text('35 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('300 gp')),
                      DataCell(Text('23 gp')),
                      DataCell(Text('30 gp')),
                      DataCell(Text('45 gp')),
                      DataCell(Text('60 gp')),
                      DataCell(Text('60 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('500 gp')),
                      DataCell(Text('38 gp')),
                      DataCell(Text('50 gp')),
                      DataCell(Text('75 gp')),
                      DataCell(Text('100 gp')),
                      DataCell(Text('100 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('850 gp')),
                      DataCell(Text('65 gp')),
                      DataCell(Text('85 gp')),
                      DataCell(Text('130 gp')),
                      DataCell(Text('170 gp')),
                      DataCell(Text('170 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('1,350 gp')),
                      DataCell(Text('100 gp')),
                      DataCell(Text('135 gp')),
                      DataCell(Text('200 gp')),
                      DataCell(Text('270 gp')),
                      DataCell(Text('270 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('2,000 gp')),
                      DataCell(Text('150 gp')),
                      DataCell(Text('200 gp')),
                      DataCell(Text('300 gp')),
                      DataCell(Text('400 gp')),
                      DataCell(Text('400 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('2,900 gp')),
                      DataCell(Text('220 gp')),
                      DataCell(Text('290 gp')),
                      DataCell(Text('440 gp')),
                      DataCell(Text('580 gp')),
                      DataCell(Text('580 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('4,000 gp')),
                      DataCell(Text('300 gp')),
                      DataCell(Text('400 gp')),
                      DataCell(Text('600 gp')),
                      DataCell(Text('800 gp')),
                      DataCell(Text('800 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('5,700 gp')),
                      DataCell(Text('430 gp')),
                      DataCell(Text('570 gp')),
                      DataCell(Text('860 gp')),
                      DataCell(Text('1,140 gp')),
                      DataCell(Text('1,140 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('8,000 gp')),
                      DataCell(Text('600 gp')),
                      DataCell(Text('800 gp')),
                      DataCell(Text('1,200 gp')),
                      DataCell(Text('1,600 gp')),
                      DataCell(Text('1,600 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('11')),
                      DataCell(Text('11,500 gp')),
                      DataCell(Text('865 gp')),
                      DataCell(Text('1,150 gp')),
                      DataCell(Text('1,725 gp')),
                      DataCell(Text('2,300 gp')),
                      DataCell(Text('2,300 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('12')),
                      DataCell(Text('16,500 gp')),
                      DataCell(Text('1,250 gp')),
                      DataCell(Text('1,650 gp')),
                      DataCell(Text('2,475 gp')),
                      DataCell(Text('3,300 gp')),
                      DataCell(Text('3,300 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('13')),
                      DataCell(Text('25,000 gp')),
                      DataCell(Text('1,875 gp')),
                      DataCell(Text('2,500 gp')),
                      DataCell(Text('3,750 gp')),
                      DataCell(Text('5,000 gp')),
                      DataCell(Text('5,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('14')),
                      DataCell(Text('36,500 gp')),
                      DataCell(Text('2,750 gp')),
                      DataCell(Text('3,650 gp')),
                      DataCell(Text('5,500 gp')),
                      DataCell(Text('7,300 gp')),
                      DataCell(Text('7,300 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('15')),
                      DataCell(Text('54,500 gp')),
                      DataCell(Text('4,100 gp')),
                      DataCell(Text('5,450 gp')),
                      DataCell(Text('8,200 gp')),
                      DataCell(Text('10,900 gp')),
                      DataCell(Text('10,900 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('16')),
                      DataCell(Text('82,500 gp')),
                      DataCell(Text('6,200 gp')),
                      DataCell(Text('8,250 gp')),
                      DataCell(Text('12,400 gp')),
                      DataCell(Text('16,500 gp')),
                      DataCell(Text('16,500 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('17')),
                      DataCell(Text('128,000 gp')),
                      DataCell(Text('9,600 gp')),
                      DataCell(Text('12,800 gp')),
                      DataCell(Text('19,200 gp')),
                      DataCell(Text('25,600 gp')),
                      DataCell(Text('25,600 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('18')),
                      DataCell(Text('208,000 gp')),
                      DataCell(Text('15,600 gp')),
                      DataCell(Text('20,800 gp')),
                      DataCell(Text('31,200 gp')),
                      DataCell(Text('41,600 gp')),
                      DataCell(Text('41,600 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('19')),
                      DataCell(Text('355,000 gp')),
                      DataCell(Text('26,600 gp')),
                      DataCell(Text('35,500 gp')),
                      DataCell(Text('53,250 gp')),
                      DataCell(Text('71,000 gp')),
                      DataCell(Text('71,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('20')),
                      DataCell(Text('490,000 gp')),
                      DataCell(Text('36,800 gp')),
                      DataCell(Text('49,000 gp')),
                      DataCell(Text('73,500 gp')),
                      DataCell(Text('98,000 gp')),
                      DataCell(Text('98,000 gp')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('treasure_by_level'.tr()),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_level'.tr())),
                    DataColumn(label: Text('pf2e_total_value'.tr())),
                    DataColumn(label: Text('pf2e_permanent_items_level'.tr())),
                    DataColumn(label: Text('pf2e_consumables_level'.tr())),
                    DataColumn(label: Text('pf2e_party_currency'.tr())),
                    DataColumn(label: Text('pf2e_currency_per_additional_pc'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('175 gp')),
                      DataCell(Text('2nd: 2, 1st: 2')),
                      DataCell(Text('2nd: 2, 1st: 3')),
                      DataCell(Text('40 gp')),
                      DataCell(Text('10 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('300 gp')),
                      DataCell(Text('3rd: 2, 2nd: 2')),
                      DataCell(Text('3rd: 2, 2nd: 2, 1st: 2')),
                      DataCell(Text('70 gp')),
                      DataCell(Text('18 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('500 gp')),
                      DataCell(Text('4th: 2, 3rd: 2')),
                      DataCell(Text('4th: 2, 3rd: 2, 2nd: 2')),
                      DataCell(Text('120 gp')),
                      DataCell(Text('30 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('850 gp')),
                      DataCell(Text('5th: 2, 4th: 2')),
                      DataCell(Text('5th: 2, 4th: 2, 3rd: 2')),
                      DataCell(Text('200 gp')),
                      DataCell(Text('50 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('1,350 gp')),
                      DataCell(Text('6th: 2, 5th: 2')),
                      DataCell(Text('6th: 2, 5th: 2, 4th: 2')),
                      DataCell(Text('320 gp')),
                      DataCell(Text('80 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('2,000 gp')),
                      DataCell(Text('7th: 2, 6th: 2')),
                      DataCell(Text('7th: 2, 6th: 2, 5th: 2')),
                      DataCell(Text('500 gp')),
                      DataCell(Text('125 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('2,900 gp')),
                      DataCell(Text('8th: 2, 7th: 2')),
                      DataCell(Text('8th: 2, 7th: 2, 6th: 2')),
                      DataCell(Text('720 gp')),
                      DataCell(Text('180 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('4,000 gp')),
                      DataCell(Text('9th: 2, 8th: 2')),
                      DataCell(Text('9th: 2, 8th: 2, 7th: 2')),
                      DataCell(Text('1,000 gp')),
                      DataCell(Text('250 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('5,700 gp')),
                      DataCell(Text('10th: 2, 9th: 2')),
                      DataCell(Text('10th: 2, 9th: 2, 8th: 2')),
                      DataCell(Text('1,400 gp')),
                      DataCell(Text('350 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('8,000 gp')),
                      DataCell(Text('11th: 2, 10th: 2')),
                      DataCell(Text('11th: 2, 10th: 2, 9th: 2')),
                      DataCell(Text('2,000 gp')),
                      DataCell(Text('500 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('11')),
                      DataCell(Text('11,500 gp')),
                      DataCell(Text('12th: 2, 11th: 2')),
                      DataCell(Text('12th: 2, 11th: 2, 10th: 2')),
                      DataCell(Text('2,800 gp')),
                      DataCell(Text('700 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('12')),
                      DataCell(Text('16,500 gp')),
                      DataCell(Text('13th: 2, 12th: 2')),
                      DataCell(Text('13th: 2, 12th: 2, 11th: 2')),
                      DataCell(Text('4,000 gp')),
                      DataCell(Text('1,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('13')),
                      DataCell(Text('25,000 gp')),
                      DataCell(Text('14th: 2, 13th: 2')),
                      DataCell(Text('14th: 2, 13th: 2, 12th: 2')),
                      DataCell(Text('6,000 gp')),
                      DataCell(Text('1,500 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('14')),
                      DataCell(Text('36,500 gp')),
                      DataCell(Text('15th: 2, 14th: 2')),
                      DataCell(Text('15th: 2, 14th: 2, 13th: 2')),
                      DataCell(Text('9,000 gp')),
                      DataCell(Text('2,250 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('15')),
                      DataCell(Text('54,500 gp')),
                      DataCell(Text('16th: 2, 15th: 2')),
                      DataCell(Text('16th: 2, 15th: 2, 14th: 2')),
                      DataCell(Text('13,000 gp')),
                      DataCell(Text('3,250 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('16')),
                      DataCell(Text('82,500 gp')),
                      DataCell(Text('17th: 2, 16th: 2')),
                      DataCell(Text('17th: 2, 16th: 2, 15th: 2')),
                      DataCell(Text('20,000 gp')),
                      DataCell(Text('5,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('17')),
                      DataCell(Text('128,000 gp')),
                      DataCell(Text('18th: 2, 17th: 2')),
                      DataCell(Text('18th: 2, 17th: 2, 16th: 2')),
                      DataCell(Text('30,000 gp')),
                      DataCell(Text('7,500 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('18')),
                      DataCell(Text('208,000 gp')),
                      DataCell(Text('19th: 2, 18th: 2')),
                      DataCell(Text('19th: 2, 18th: 2, 17th: 2')),
                      DataCell(Text('48,000 gp')),
                      DataCell(Text('12,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('19')),
                      DataCell(Text('355,000 gp')),
                      DataCell(Text('20th: 2, 19th: 2')),
                      DataCell(Text('20th: 2, 19th: 2, 18th: 2')),
                      DataCell(Text('80,000 gp')),
                      DataCell(Text('20,000 gp')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('20')),
                      DataCell(Text('490,000 gp')),
                      DataCell(Text('20th: 4')),
                      DataCell(Text('20th: 4, 19th: 2')),
                      DataCell(Text('140,000 gp')),
                      DataCell(Text('35,000 gp')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('victory_points'.tr()),
          children: [
            // Accumulating Rolls Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_accumulating_rolls'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('pf2e_accumulating_critical_success'.tr()),
                  Text('pf2e_accumulating_success'.tr()),
                  Text('pf2e_accumulating_critical_failure'.tr()),
                ],
              ),
            ),
            
            // Diminishing Rolls Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_diminishing_rolls'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('pf2e_diminishing_critical_success'.tr()),
                  Text('pf2e_diminishing_success'.tr()),
                  Text('pf2e_diminishing_failure'.tr()),
                  Text('pf2e_diminishing_critical_failure'.tr()),
                ],
              ),
            ),
            
            // Victory Point Scales Table
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('pf2e_victory_point_scales'.tr(), 
                style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: DataTable(
                  columns: [
                    DataColumn(label: Text('pf2e_duration_challenge'.tr())),
                    DataColumn(label: Text('pf2e_vp_end_point'.tr())),
                    DataColumn(label: Text('pf2e_vp_thresholds'.tr())),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('pf2e_quick_encounter'.tr())),
                      DataCell(Text('3-5')),
                      DataCell(Text('—')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_long_encounter'.tr())),
                      DataCell(Text('7-10')),
                      DataCell(Text('4')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_most_session'.tr())),
                      DataCell(Text('15-25')),
                      DataCell(Text('5, 10, 15')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_adventure_wide_sideline'.tr())),
                      DataCell(Text('15-20')),
                      DataCell(Text('5, 10, 15')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('pf2e_adventure_wide_forefront'.tr())),
                      DataCell(Text('25-50')),
                      DataCell(Text('10, 20, 30, 40')),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('xp_awards'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("pf2e_accomplishment_awards".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_accomplishment".tr())),
                        DataColumn(label: Text("pf2e_xp_award".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_minor".tr())),
                          DataCell(Text("10 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_moderate".tr())),
                          DataCell(Text("30 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_major".tr())),
                          DataCell(Text("80 XP")),
                        ]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("pf2e_accomplishment_note".tr(), 
                       style: const TextStyle(fontStyle: FontStyle.italic)),
                  const SizedBox(height: 16),
                  Text("pf2e_adversary_level_awards".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_adversary_level".tr())),
                        DataColumn(label: Text("pf2e_xp_award".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_4".tr())),
                          DataCell(Text("10 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_3".tr())),
                          DataCell(Text("15 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_2".tr())),
                          DataCell(Text("20 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_1".tr())),
                          DataCell(Text("30 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level".tr())),
                          DataCell(Text("40 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_1".tr())),
                          DataCell(Text("60 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_2".tr())),
                          DataCell(Text("80 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_3".tr())),
                          DataCell(Text("120 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_4".tr())),
                          DataCell(Text("160 XP")),
                        ]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text("pf2e_hazard_awards".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_level".tr())),
                        DataColumn(label: Text("pf2e_simple_hazard".tr())),
                        DataColumn(label: Text("pf2e_complex_hazard".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_4".tr())),
                          DataCell(Text("2 XP")),
                          DataCell(Text("10 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_3".tr())),
                          DataCell(Text("3 XP")),
                          DataCell(Text("15 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_2".tr())),
                          DataCell(Text("4 XP")),
                          DataCell(Text("20 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_minus_1".tr())),
                          DataCell(Text("6 XP")),
                          DataCell(Text("30 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level".tr())),
                          DataCell(Text("8 XP")),
                          DataCell(Text("40 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_1".tr())),
                          DataCell(Text("12 XP")),
                          DataCell(Text("60 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_2".tr())),
                          DataCell(Text("16 XP")),
                          DataCell(Text("80 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_3".tr())),
                          DataCell(Text("24 XP")),
                          DataCell(Text("120 XP")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_party_level_plus_4".tr())),
                          DataCell(Text("32 XP")),
                          DataCell(Text("160 XP")),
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
          title: Text('elite_weak_adjustments'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Elite Adjustment Section
                  Text("pf2e_elite_adjustment".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text("pf2e_elite_rules".tr()),
                  const SizedBox(height: 4),
                  Text("pf2e_elite_rule_1".tr()),
                  Text("pf2e_elite_rule_2".tr()),
                  Text("pf2e_elite_rule_3".tr()),
                  const SizedBox(height: 8),
                  
                  // Elite HP Table
                  Text("pf2e_elite_hp_table".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_starting_level".tr())),
                        DataColumn(label: Text("pf2e_hp_increase".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_level_1_or_lower".tr())),
                          DataCell(Text("10")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("2-4")),
                          DataCell(Text("15")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("5-19")),
                          DataCell(Text("20")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("20+")),
                          DataCell(Text("30")),
                        ]),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Weak Adjustment Section
                  Text("pf2e_weak_adjustment".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text("pf2e_weak_rules".tr()),
                  const SizedBox(height: 4),
                  Text("pf2e_weak_rule_1".tr()),
                  Text("pf2e_weak_rule_2".tr()),
                  Text("pf2e_weak_rule_3".tr()),
                  const SizedBox(height: 8),
                  
                  // Weak HP Table
                  Text("pf2e_weak_hp_table".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_starting_level".tr())),
                        DataColumn(label: Text("pf2e_hp_decrease".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("1-2")),
                          DataCell(Text("-10")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("3-5")),
                          DataCell(Text("-15")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("6-20")),
                          DataCell(Text("-20")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("21+")),
                          DataCell(Text("-30")),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ReferenceTabPF2e extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ExpansionTile(
          title: Text('pf2e_dc_adjustments'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("pf2e_dc_adjustments_rules".tr()),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_difficulty".tr())),
                        DataColumn(label: Text("pf2e_adjustment".tr())),
                        DataColumn(label: Text("pf2e_rarity".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_incredibly_easy".tr())),
                          DataCell(Text("-10")),
                          DataCell(Text("-")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_very_easy".tr())),
                          DataCell(Text("-5")),
                          DataCell(Text("-")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_dc_easy".tr())),
                          DataCell(Text("-2")),
                          DataCell(Text("-")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_dc_hard".tr())),
                          DataCell(Text("+2")),
                          DataCell(Text("pf2e_uncommon".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_very_hard".tr())),
                          DataCell(Text("+5")),
                          DataCell(Text("pf2e_rare".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_incredibly_hard".tr())),
                          DataCell(Text("+10")),
                          DataCell(Text("pf2e_unique".tr())),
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
          title: Text('pf2e_dcs_by_level'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("pf2e_dcs_by_level_rules".tr()),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_level".tr())),
                        DataColumn(label: Text("pf2e_dc".tr())),
                        DataColumn(label: Text("pf2e_spell_rank".tr())),
                        DataColumn(label: Text("pf2e_dc".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("0")),
                          DataCell(Text("14")),
                          DataCell(Text("1st")),
                          DataCell(Text("15")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("1")),
                          DataCell(Text("15")),
                          DataCell(Text("2nd")),
                          DataCell(Text("18")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("2")),
                          DataCell(Text("16")),
                          DataCell(Text("3rd")),
                          DataCell(Text("20")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("3")),
                          DataCell(Text("18")),
                          DataCell(Text("4th")),
                          DataCell(Text("23")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("4")),
                          DataCell(Text("19")),
                          DataCell(Text("5th")),
                          DataCell(Text("26")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("5")),
                          DataCell(Text("20")),
                          DataCell(Text("6th")),
                          DataCell(Text("28")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("6")),
                          DataCell(Text("22")),
                          DataCell(Text("7th")),
                          DataCell(Text("31")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("7")),
                          DataCell(Text("23")),
                          DataCell(Text("8th")),
                          DataCell(Text("34")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("8")),
                          DataCell(Text("24")),
                          DataCell(Text("9th")),
                          DataCell(Text("36")),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("9")),
                          DataCell(Text("26")),
                          DataCell(Text("10th")),
                          DataCell(Text("39")),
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
          title: Text('simple_dcs'.tr()),
          children: [
            ListTile(
              title: Text('untrained_dc'.tr()),
              subtitle: Text('dc_10'.tr()),
            ),
            ListTile(
              title: Text('trained_dc'.tr()),
              subtitle: Text('dc_15'.tr()),
            ),
            ListTile(
              title: Text('expert_dc'.tr()),
              subtitle: Text('dc_20'.tr()),
            ),
            ListTile(
              title: Text('master_dc'.tr()),
              subtitle: Text('dc_30'.tr()),
            ),
            ListTile(
              title: Text('legendary_dc'.tr()),
              subtitle: Text('dc_40'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('material_statistics'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("pf2e_material_hardness_hp_bt".tr(), 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: [
                        DataColumn(label: Text("pf2e_material".tr())),
                        DataColumn(label: Text("pf2e_hardness".tr())),
                        DataColumn(label: Text("pf2e_hp".tr())),
                        DataColumn(label: Text("pf2e_bt".tr())),
                        DataColumn(label: Text("pf2e_example_items".tr())),
                      ],
                      rows: [
                        DataRow(cells: [
                          DataCell(Text("pf2e_paper".tr())),
                          DataCell(Text("0")),
                          DataCell(Text("1")),
                          DataCell(Text("—")),
                          DataCell(Text("pf2e_paper_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_cloth".tr())),
                          DataCell(Text("0")),
                          DataCell(Text("1")),
                          DataCell(Text("—")),
                          DataCell(Text("pf2e_cloth_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_glass".tr())),
                          DataCell(Text("0")),
                          DataCell(Text("1")),
                          DataCell(Text("—")),
                          DataCell(Text("pf2e_glass_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_cloth".tr())),
                          DataCell(Text("1")),
                          DataCell(Text("4")),
                          DataCell(Text("2")),
                          DataCell(Text("pf2e_cloth_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_glass".tr())),
                          DataCell(Text("1")),
                          DataCell(Text("2")),
                          DataCell(Text("1")),
                          DataCell(Text("pf2e_glass_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_glass_structure".tr())),
                          DataCell(Text("2")),
                          DataCell(Text("8")),
                          DataCell(Text("4")),
                          DataCell(Text("pf2e_glass_structure_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_leather".tr())),
                          DataCell(Text("2")),
                          DataCell(Text("8")),
                          DataCell(Text("4")),
                          DataCell(Text("pf2e_leather_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_rope".tr())),
                          DataCell(Text("2")),
                          DataCell(Text("8")),
                          DataCell(Text("4")),
                          DataCell(Text("pf2e_rope_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_wood".tr())),
                          DataCell(Text("3")),
                          DataCell(Text("12")),
                          DataCell(Text("6")),
                          DataCell(Text("pf2e_wood_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_leather".tr())),
                          DataCell(Text("4")),
                          DataCell(Text("16")),
                          DataCell(Text("8")),
                          DataCell(Text("pf2e_leather_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_rope".tr())),
                          DataCell(Text("4")),
                          DataCell(Text("16")),
                          DataCell(Text("8")),
                          DataCell(Text("pf2e_rope_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_stone".tr())),
                          DataCell(Text("5")),
                          DataCell(Text("16")),
                          DataCell(Text("8")),
                          DataCell(Text("pf2e_stone_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_thin_iron_steel".tr())),
                          DataCell(Text("5")),
                          DataCell(Text("20")),
                          DataCell(Text("10")),
                          DataCell(Text("pf2e_iron_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_wood_heavy".tr())),
                          DataCell(Text("5")),
                          DataCell(Text("20")),
                          DataCell(Text("10")),
                          DataCell(Text("pf2e_wood_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_stone_heavy".tr())),
                          DataCell(Text("7")),
                          DataCell(Text("28")),
                          DataCell(Text("14")),
                          DataCell(Text("pf2e_stone_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_iron_steel".tr())),
                          DataCell(Text("9")),
                          DataCell(Text("36")),
                          DataCell(Text("18")),
                          DataCell(Text("pf2e_iron_heavy_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_wooden_structure".tr())),
                          DataCell(Text("10")),
                          DataCell(Text("40")),
                          DataCell(Text("20")),
                          DataCell(Text("pf2e_wooden_structure_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_stone_structure".tr())),
                          DataCell(Text("14")),
                          DataCell(Text("56")),
                          DataCell(Text("28")),
                          DataCell(Text("pf2e_stone_structure_examples".tr())),
                        ]),
                        DataRow(cells: [
                          DataCell(Text("pf2e_iron_steel_structure".tr())),
                          DataCell(Text("18")),
                          DataCell(Text("72")),
                          DataCell(Text("36")),
                          DataCell(Text("pf2e_iron_structure_examples".tr())),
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
          title: Text('specific_skill_dcs'.tr()),
          children: [
            ListTile(
              title: Text('pf2e_craft_skill'.tr()),
              subtitle: Text('pf2e_craft_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_earn_income_tasks'.tr()),
              subtitle: Text('pf2e_earn_income_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_gather_information'.tr()),
              subtitle: Text('pf2e_gather_information_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_identify_magic_learn_spell'.tr()),
              subtitle: Text('pf2e_identify_magic_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_recall_knowledge'.tr()),
              subtitle: Text('pf2e_recall_knowledge_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_sense_direction'.tr()),
              subtitle: Text('pf2e_sense_direction_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_social_skills'.tr()),
              subtitle: Text('pf2e_social_skills_dc_rule'.tr()),
            ),
            ListTile(
              title: Text('pf2e_track_skill'.tr()),
              subtitle: Text('pf2e_track_dc_rule'.tr()),
            ),
          ],
        ),
        ExpansionTile(
          title: Text('weapon_traits'.tr()),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // First set of traits (A-C)
                    ListTile(
                      title: Text('pf2e_agile_trait'.tr()),
                      subtitle: Text('pf2e_agile_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_alchemical_trait'.tr()),
                      subtitle: Text('pf2e_alchemical_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_attached_trait'.tr()),
                      subtitle: Text('pf2e_attached_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_backstabber_trait'.tr()),
                      subtitle: Text('pf2e_backstabber_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_backswing_trait'.tr()),
                      subtitle: Text('pf2e_backswing_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_brace_trait'.tr()),
                      subtitle: Text('pf2e_brace_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_brutal_trait'.tr()),
                      subtitle: Text('pf2e_brutal_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_capacity_trait'.tr()),
                      subtitle: Text('pf2e_capacity_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_climbing_trait'.tr()),
                      subtitle: Text('pf2e_climbing_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_clockwork_trait'.tr()),
                      subtitle: Text('pf2e_clockwork_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_cobbled_trait'.tr()),
                      subtitle: Text('pf2e_cobbled_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_combination_trait'.tr()),
                      subtitle: Text('pf2e_combination_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_concealable_trait'.tr()),
                      subtitle: Text('pf2e_concealable_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_concussive_trait'.tr()),
                      subtitle: Text('pf2e_concussive_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_critical_fusion_trait'.tr()),
                      subtitle: Text('pf2e_critical_fusion_description'.tr()),
                    ),
                    
                    // D-F traits
                    ListTile(
                      title: Text('pf2e_deadly_trait'.tr()),
                      subtitle: Text('pf2e_deadly_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_disarm_trait'.tr()),
                      subtitle: Text('pf2e_disarm_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_double_barrel_trait'.tr()),
                      subtitle: Text('pf2e_double_barrel_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_fatal_trait'.tr()),
                      subtitle: Text('pf2e_fatal_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_fatal_aim_trait'.tr()),
                      subtitle: Text('pf2e_fatal_aim_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_finesse_trait'.tr()),
                      subtitle: Text('pf2e_finesse_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_forceful_trait'.tr()),
                      subtitle: Text('pf2e_forceful_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_free_hand_trait'.tr()),
                      subtitle: Text('pf2e_free_hand_description'.tr()),
                    ),
                    
                    // G-N traits
                    ListTile(
                      title: Text('pf2e_grapple_trait'.tr()),
                      subtitle: Text('pf2e_grapple_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_hampering_trait'.tr()),
                      subtitle: Text('pf2e_hampering_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_injection_trait'.tr()),
                      subtitle: Text('pf2e_injection_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_jousting_trait'.tr()),
                      subtitle: Text('pf2e_jousting_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_kickback_trait'.tr()),
                      subtitle: Text('pf2e_kickback_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_modular_trait'.tr()),
                      subtitle: Text('pf2e_modular_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_nonlethal_trait'.tr()),
                      subtitle: Text('pf2e_nonlethal_description'.tr()),
                    ),
                    
                    // P-R traits
                    ListTile(
                      title: Text('pf2e_parry_trait'.tr()),
                      subtitle: Text('pf2e_parry_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_propulsive_trait'.tr()),
                      subtitle: Text('pf2e_propulsive_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_ranged_trip_trait'.tr()),
                      subtitle: Text('pf2e_ranged_trip_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_razing_trait'.tr()),
                      subtitle: Text('pf2e_razing_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_reach_trait'.tr()),
                      subtitle: Text('pf2e_reach_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_recovery_trait'.tr()),
                      subtitle: Text('pf2e_recovery_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_reload_trait'.tr()),
                      subtitle: Text('pf2e_reload_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_repeating_trait'.tr()),
                      subtitle: Text('pf2e_repeating_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_resonant_trait'.tr()),
                      subtitle: Text('pf2e_resonant_description'.tr()),
                    ),
                    
                    // S-V traits
                    ListTile(
                      title: Text('pf2e_scatter_trait'.tr()),
                      subtitle: Text('pf2e_scatter_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_shove_trait'.tr()),
                      subtitle: Text('pf2e_shove_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_sweep_trait'.tr()),
                      subtitle: Text('pf2e_sweep_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_tearing_trait'.tr()),
                      subtitle: Text('pf2e_tearing_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_tethered_trait'.tr()),
                      subtitle: Text('pf2e_tethered_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_thrown_trait'.tr()),
                      subtitle: Text('pf2e_thrown_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_training_trait'.tr()),
                      subtitle: Text('pf2e_training_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_trip_trait'.tr()),
                      subtitle: Text('pf2e_trip_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_twin_trait'.tr()),
                      subtitle: Text('pf2e_twin_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_two_hand_trait'.tr()),
                      subtitle: Text('pf2e_two_hand_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_unarmed_trait'.tr()),
                      subtitle: Text('pf2e_unarmed_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_vehicular_trait'.tr()),
                      subtitle: Text('pf2e_vehicular_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_venomous_trait'.tr()),
                      subtitle: Text('pf2e_venomous_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_versatile_trait'.tr()),
                      subtitle: Text('pf2e_versatile_description'.tr()),
                    ),
                    ListTile(
                      title: Text('pf2e_volley_trait'.tr()),
                      subtitle: Text('pf2e_volley_description'.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ============================================
// D&D 5e TABS
// ============================================

