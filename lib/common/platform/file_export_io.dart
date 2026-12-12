import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      '${dir.path}/favorites-${DateTime.now().millisecondsSinceEpoch}.json',
    );
    await file.writeAsString(contents, flush: true);
    return Saved(file.path);
  } catch (_) {
    return const FailedExport();
  }
}
