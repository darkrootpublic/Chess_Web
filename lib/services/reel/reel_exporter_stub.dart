import 'dart:typed_data';
import 'reel_assets.dart';
import 'reel_models.dart';
import 'reel_timeline.dart';
import 'music_synth.dart';

class ReelExportResult {
  final String location;
  final String fileName;
  final bool inGallery;
  const ReelExportResult(this.location, this.fileName, this.inGallery);
}

class ReelCancelled implements Exception {
  @override
  String toString() => 'Export cancelled';
}

/// Web stub: native MP4 encoding (MediaCodec) is not available on web.
class ReelExporter {
  bool _cancel = false;
  void cancel() => _cancel = true;

  Future<ReelExportResult> render({
    required ReelTimeline tl,
    required ReelSource src,
    required ReelOptions o,
    required PieceAtlas atlas,
    required ReelAssets assets,
    int width = 720,
    int height = 1280,
    int fps = 30,
    required void Function(double value, String status) progress,
  }) async {
    throw 'Video export is not supported on web. Use the Android app to export reels.';
  }

  static Future<void> share(String contentUri) async {}

  static Future<String> writeWav(Uint8List pcm, {int sampleRate = kReelSampleRate}) async {
    throw 'Audio export not supported on web.';
  }
}
