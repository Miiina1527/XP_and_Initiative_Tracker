import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/campaigns_provider.dart';
import '../providers/jugadores_provider.dart';
import '../providers/monstruos_provider.dart';
import '../providers/settings_provider.dart';
import '../screens/iniciativa_screen.dart';
import '../utils/backup_file.dart';
import '../utils/campaign_backup.dart';

class BackupActions extends ConsumerStatefulWidget {
  const BackupActions({super.key});

  @override
  ConsumerState<BackupActions> createState() => _BackupActionsState();
}

class _BackupActionsState extends ConsumerState<BackupActions> {
  bool _busy = false;
  final _backup = CampaignBackup();

  Future<void> _export() async {
    setState(() => _busy = true);
    try {
      downloadBackupFile(await _backup.exportJson());
    } catch (error, stack) {
      _error(error, stack);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    setState(() => _busy = true);
    try {
      final json = await pickBackupFile();
      if (json == null || !mounted) return;
      _backup.validate(json);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('backup_confirm_title'.tr()),
          content: Text('backup_confirm_body'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('backup_import'.tr()),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      final container = ProviderScope.containerOf(context, listen: false);
      await _backup.restore(json);
      container.invalidate(campaignsProvider);
      container.invalidate(jugadoresProvider);
      container.invalidate(jugadoresProviderForSlot);
      container.invalidate(monstruosProvider);
      container.invalidate(monstruosProviderForSlot);
      container.invalidate(settingsProvider);
      container.invalidate(sistemaJuegoProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('backup_complete'.tr())),
        );
      }
    } catch (error, stack) {
      _error(error, stack);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _error(Object error, StackTrace stack) {
    debugPrint('Backup error: $error\n$stack');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${'error'.tr()}: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'backup_export'.tr(),
          onPressed: _busy ? null : _export,
          icon: const Icon(Icons.file_download),
        ),
        IconButton(
          tooltip: 'backup_import'.tr(),
          onPressed: _busy ? null : _import,
          icon: const Icon(Icons.file_upload),
        ),
      ],
    );
  }
}
