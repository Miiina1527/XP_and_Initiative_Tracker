// ignore: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:async';
import 'dart:convert';

Future<String?> pickBackupFile() {
  final result = Completer<String?>();
  final input = html.FileUploadInputElement()
    ..accept = '.json,application/json'
    ..style.display = 'none';
  html.document.body!.append(input);
  input.on['cancel'].listen((_) {
    if (!result.isCompleted) result.complete(null);
  });
  input.onChange.listen((_) {
    final files = input.files;
    if (files == null || files.isEmpty) {
      if (!result.isCompleted) result.complete(null);
      return;
    }
    final reader = html.FileReader();
    reader.onLoad.listen((_) {
      if (!result.isCompleted) result.complete(reader.result as String);
    });
    reader.onError.listen((_) {
      if (!result.isCompleted) {
        result.completeError(StateError('Could not read the backup file.'));
      }
    });
    reader.readAsText(files.first, 'utf-8');
  });
  input.click();
  return result.future.whenComplete(input.remove);
}

void downloadBackupFile(String data) {
  final blob = html.Blob([utf8.encode(data)], 'application/json');
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..download = 'campaign-backup.json'
    ..style.display = 'none';
  html.document.body!.append(anchor);
  anchor.click();
  anchor.remove();
  Future<void>.delayed(const Duration(seconds: 1), () {
    html.Url.revokeObjectUrl(url);
  });
}
