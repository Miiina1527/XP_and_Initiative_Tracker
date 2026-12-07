Future<String?> pickBackupFile() =>
    Future.error(UnsupportedError('Backup files are available on web only.'));

void downloadBackupFile(String data) =>
    throw UnsupportedError('Backup files are available on web only.');
