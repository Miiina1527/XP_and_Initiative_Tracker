import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:xp_and_initiative_tracker/models/campaign.dart';
import 'package:xp_and_initiative_tracker/models/jugador.dart';
import 'package:xp_and_initiative_tracker/models/monster.dart';
import 'package:xp_and_initiative_tracker/providers/campaigns_provider.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('tracker_test_');
    Hive.init(directory.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(JugadorAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(MonsterAdapter());
    if (!Hive.isAdapterRegistered(10)) Hive.registerAdapter(CampaignAdapter());
    await Hive.openBox('campaigns');
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('loads saved campaigns before accepting edits', () async {
    final box = Hive.box('campaigns');
    await box.put('slots', [
      Campaign(slot: 0, name: 'Existing', system: 'pf1'),
      null,
      null,
      null,
    ]);

    final notifier = CampaignsNotifier();
    expect(notifier.state[0]?.name, 'Existing');
    expect(await notifier.createCampaign(1, 'New', 'dnd5'), isTrue);

    final reloaded = CampaignsNotifier();
    expect(reloaded.state[0]?.name, 'Existing');
    expect(reloaded.state[1]?.name, 'New');
    notifier.dispose();
    reloaded.dispose();
  });

  test('deleting a Daggerheart campaign removes only its own records',
      () async {
    final notifier = CampaignsNotifier();
    expect(
        await notifier.createCampaign(0, 'Daggerheart', 'daggerheart'), isTrue);
    expect(await notifier.createCampaign(1, 'Pathfinder', 'pf1'), isTrue);
    final daggerheart = await Hive.openBox('daggerheart_slot_0');
    final other = await Hive.openBox('daggerheart_slot_1');
    final templates = await Hive.openBox('daggerheart_monsters_slot_0');
    final otherTemplates = await Hive.openBox('daggerheart_monsters_slot_1');
    await daggerheart.put('character', {'name': 'First'});
    await other.put('character', {'name': 'Second'});
    await templates.put('monster', {'name': 'First monster'});
    await otherTemplates.put('monster', {'name': 'Second monster'});

    await notifier.deleteCampaign(0);

    final reopened = await Hive.openBox('daggerheart_slot_0');
    final reopenedTemplates = await Hive.openBox('daggerheart_monsters_slot_0');
    expect(reopened.isEmpty, isTrue);
    expect(reopenedTemplates.isEmpty, isTrue);
    expect(other.get('character'), {'name': 'Second'});
    expect(otherTemplates.get('monster'), {'name': 'Second monster'});
    expect(notifier.state[1]?.name, 'Pathfinder');
    notifier.dispose();
  });
}
