import 'package:flutter/foundation.dart';

class AnomalyService {
  static final AnomalyService _instance = AnomalyService._internal();
  factory AnomalyService() => _instance;
  AnomalyService._internal();

  AnomalyResult checkMortality({
    required int deadCount,
    required int initialCount,
    required DateTime eventDate,
  }) {
    if (initialCount <= 0) {
      return AnomalyResult(isAnomaly: false, severity: 'none', message: 'No initial count recorded');
    }

    final mortalityRate = deadCount / initialCount;

    if (mortalityRate >= 0.10) {
      return AnomalyResult(
        isAnomaly: true,
        severity: 'critical',
        message: 'Critical mortality rate: ${(mortalityRate * 100).toStringAsFixed(1)}% (Threshold: 10%)',
      );
    } else if (mortalityRate >= 0.05) {
      return AnomalyResult(
        isAnomaly: true,
        severity: 'warning',
        message: 'Elevated mortality rate: ${(mortalityRate * 100).toStringAsFixed(1)}% (Threshold: 5%)',
      );
    }

    return AnomalyResult(isAnomaly: false, severity: 'normal', message: 'Normal mortality rate');
  }

  AnomalyResult checkFeedConsumption({
    required int consumed,
    required int expected,
  }) {
    final ratio = consumed / expected;
    if (ratio < 0.80) {
      return AnomalyResult(
        isAnomaly: true,
        severity: 'warning',
        message: 'Feed consumption is ${(ratio * 100).toStringAsFixed(0)}% of expected',
      );
    }
    return AnomalyResult(isAnomaly: false, severity: 'normal', message: 'Feed consumption normal');
  }

  AnomalyResult checkWaterConsumption({
    required int consumed,
    required int expected,
  }) {
    final ratio = consumed / expected;
    if (ratio < 0.80) {
      return AnomalyResult(
        isAnomaly: true,
        severity: 'warning',
        message: 'Water consumption is ${(ratio * 100).toStringAsFixed(0)}% of expected',
      );
    }
    return AnomalyResult(isAnomaly: false, severity: 'normal', message: 'Water consumption normal');
  }
}

class AnomalyResult {
  final bool isAnomaly;
  final String severity;
  final String message;

  AnomalyResult({
    required this.isAnomaly,
    required this.severity,
    required this.message,
  });
}
