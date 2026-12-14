import 'dart:async';

class LanException implements Exception {
  final String message;
  const LanException(this.message);
  @override
  String toString() => message;
}

/// Web stub: direct TCP LAN play is not available in the browser.
class LanLink {
  bool closed = true;
  String get remoteAddress => '';
  void attach(void Function(Map<String, dynamic>) handler, {void Function()? onClose}) {
    onClose?.call();
  }
  void pauseDelivery() {}
  void send(Map<String, dynamic> m) {}
  void close() { closed = true; }
}

class LanHost {
  static const int port = 47652;
  final int portUsed;
  final String pin;
  final void Function(LanLink link, String guestName) onGuest;
  dynamic _server;
  LanHost._(this._server, this.portUsed, this.pin, this.onGuest);

  static Future<LanHost> start({required void Function(LanLink link, String guestName) onGuest}) async {
    throw const LanException('Local Wi‑Fi play is not supported on web.');
  }

  Future<List<String>> localIps() async => [];
  Future<void> stop() async {}
}

class LanJoin {
  static Future<(LanLink, Map<String, dynamic>)> connect({required String host, required String pin, required String name, int port = LanHost.port}) async {
    throw const LanException('Local Wi‑Fi play is not supported on web.');
  }
}
