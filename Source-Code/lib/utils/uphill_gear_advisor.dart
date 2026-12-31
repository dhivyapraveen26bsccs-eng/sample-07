enum VehicleLoad { light, moderate, heavy }

class GearRecommendation {
  const GearRecommendation({
    required this.gear,
    required this.safeSpeedRange,
    required this.rpmTip,
    required this.safetyNote,
    required this.isCritical,
  });

  final String gear;
  final String safeSpeedRange;
  final String rpmTip;
  final String safetyNote;
  final bool isCritical;
}

abstract final class UphillGearAdvisor {
  /// Returns an uphill gear recommendation based on road slope (%),
  /// vehicle speed (km/h), and load condition.
  static GearRecommendation recommend({
    required double slopePercent,
    required double speedKmh,
    required VehicleLoad load,
  }) {
    final loadPenalty = switch (load) {
      VehicleLoad.light => 0.0,
      VehicleLoad.moderate => 2.0,
      VehicleLoad.heavy => 4.0,
    };

    final effectiveSlope = slopePercent + loadPenalty;

    if (effectiveSlope >= 15 || (effectiveSlope >= 12 && speedKmh < 18)) {
      return const GearRecommendation(
        gear: '1st Gear',
        safeSpeedRange: '10–20 km/h',
        rpmTip: 'Keep steady throttle; avoid slipping the clutch.',
        safetyNote:
            'Very steep climb. Stay in 1st gear until the slope eases and never coast in neutral.',
        isCritical: true,
      );
    }

    if (effectiveSlope >= 10 || speedKmh < 30) {
      return const GearRecommendation(
        gear: '2nd Gear',
        safeSpeedRange: '20–35 km/h',
        rpmTip: 'Maintain strong mid-range torque for smooth pulling power.',
        safetyNote:
            'Steep ghat gradient. Shift down early before hairpin bends so you do not stall mid-turn.',
        isCritical: effectiveSlope >= 13,
      );
    }

    if (effectiveSlope >= 6 || speedKmh < 45) {
      return const GearRecommendation(
        gear: '3rd Gear',
        safeSpeedRange: '30–45 km/h',
        rpmTip: 'Use steady acceleration; downshift if RPM drops quickly.',
        safetyNote:
            'Moderate uphill climb. Keep safe spacing behind slower heavy vehicles.',
        isCritical: false,
      );
    }

    return const GearRecommendation(
      gear: '4th Gear',
      safeSpeedRange: '40–55 km/h',
      rpmTip: 'Light climb — keep an eye on the next slope sign.',
      safetyNote:
          'Gentle gradient. Be prepared to drop to 3rd or 2nd gear as you enter steeper sections.',
      isCritical: false,
    );
  }
}
