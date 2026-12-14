import 'dart:async';

class EnginePackFileInfo {
  final String file;
  final String sha256;
  final int sizeBytes;
  const EnginePackFileInfo({required this.file, required this.sha256, required this.sizeBytes});
}

class EnginePackManifest {
  final int version;
  final Map<String, EnginePackFileInfo> engines;
  const EnginePackManifest({required this.version, required this.engines});
}

class EnginePackException implements Exception {
  final String message;
  const EnginePackException(this.message);
  @override
  String toString() => message;
}

/// Web stub: native Stockfish engine pack is not available on web.
class EnginePackService {
  EnginePackService._();
  static final EnginePackService instance = EnginePackService._();

  bool get downloading => false;
  String? get abiKey => null;
  bool get isSupported => false;

  Future<dynamic> installedEngineFile() async => null;
  Future<bool> isInstalled() async => false;
  Future<int> installedVersion() async => 0;
  Future<int> installedSizeBytes() async => 0;
  Future<EnginePackManifest> fetchManifest() async => throw const EnginePackException('Engine download is not supported on web.');
  Future<void> download({void Function(int received, int total)? onProgress}) async {
    throw const EnginePackException('Engine download is not supported on web.');
  }
  void cancelDownload() {}
  Future<void> deleteInstalled() async {}
  Future<void> remove() async {}

  static String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
