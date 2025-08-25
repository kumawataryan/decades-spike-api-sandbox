
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import '../utils/env.dart';

class SpikeService {
  static const MethodChannel _channel = MethodChannel('spike_flutter_bridge');
  final _log = Logger();

  Future<void> initialize() async {
    final args = {
      'apiKey': Env.spikeApiKey,
      'projectId': Env.spikeProjectId,
    };
    _log.i('Spike initialize: $args');
    await _channel.invokeMethod('initialize', args);
  }

  Future<Map<String, dynamic>> connectSource({required String provider}) async {
    final args = {'provider': provider};
    _log.i('Spike connectSource: $args');
    final result = await _channel.invokeMethod('connectSource', args);
    if (result is String) {
      return jsonDecode(result) as Map<String, dynamic>;
    }
    return Map<String, dynamic>.from(result as Map);
  }

  Future<List<dynamic>> getDailySummary({
    required String userId,
    String? startDate,
    String? endDate,
  }) async {
    final args = {
      'userId': userId,
      if (startDate != null) 'startDate': startDate,
      if (endDate != null) 'endDate': endDate,
    };
    _log.i('Spike getDailySummary: $args');
    final result = await _channel.invokeMethod('getDailySummary', args);
    if (result is String) {
      final decoded = jsonDecode(result);
      return (decoded as List?) ?? [];
    }
    return List<dynamic>.from(result as List);
  }
}
