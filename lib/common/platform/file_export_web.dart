import 'dart:js_interop';
import 'dart:async';

import 'package:web/web.dart' as web;

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final blob = web.Blob(
      [contents.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    try {
      final anchor = web.HTMLAnchorElement()
        ..href = url
        ..download = 'favorites.json';
      web.document.body?.appendChild(anchor);
      anchor.click();
      anchor.remove();
    } finally {
      Timer(const Duration(seconds: 1), () => web.URL.revokeObjectURL(url));
    }
    return const Downloaded();
  } catch (_) {
    return const FailedExport();
  }
}
