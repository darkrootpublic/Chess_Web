import 'dart:async';
import 'package:flutter/foundation.dart';

class EngineLine {
  final int multipv, depth;
  final int whiteCp;
  final int? mate;
  final List<String> pv;
  EngineLine(this.multipv, this.depth, this.whiteCp, this.mate, this.pv);
  String? get best => pv.isEmpty ? null : pv.first;
}

/// Web stub: native Stockfish (FFI) is not available on web.
/// The app still runs; vs-computer/analysis features will report engine unavailable.
class EngineService {
  static final EngineService instance = EngineService._();
  EngineService._();

  bool available = false;
  bool packMissing = false;

  static bool validFen(String fen) => RegExp(r'^[1-8pnbrqkPNBRQK/]{15,80} [wb] (-|[KQkq]{1,4}) (-|[a-h][36]) \d{1,3} \d{1,4}$').hasMatch(fen);

  Future<bool> init() async { available = false; packMissing = true; return false; }
  Future<bool> restart() async => init();
  Future<void> newGame() async {}
  void stop() {}
  Future<List<EngineLine>> analyse(String fen, {int movetimeMs = 300, int multiPv = 1, int? depth}) async => [];
  Future<String?> bestMove(String fen, {int movetimeMs = 1000, int? depth, int? skill, int? elo}) async => null;
  Future<void> dispose() async {}
}
