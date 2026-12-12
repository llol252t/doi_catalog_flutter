sealed class ExportResult {
  const ExportResult();
}

final class Saved extends ExportResult {
  const Saved(this.path);
  final String path;
}

final class Downloaded extends ExportResult {
  const Downloaded();
}

final class UnsupportedExport extends ExportResult {
  const UnsupportedExport();
}

final class FailedExport extends ExportResult {
  const FailedExport();
}
