enum Difficulty { easy, moderate, steep }

class GhatHazard {
  const GhatHazard({
    required this.title,
    required this.distanceMeters,
    required this.instruction,
    required this.recommendedSpeedKmh,
    required this.recommendedGear,
    this.isHairpin = false,
    this.isDescent = false,
  });

  final String title;
  final int distanceMeters;
  final String instruction;
  final int recommendedSpeedKmh;
  final String recommendedGear;
  final bool isHairpin;
  final bool isDescent;
}

class GhatRoute {
  const GhatRoute({
    required this.id,
    required this.name,
    required this.region,
    required this.distanceKm,
    required this.hairpinCount,
    required this.maxElevationM,
    required this.maxGradientPercent,
    required this.difficulty,
    required this.weatherAdvisory,
    required this.landmarks,
    required this.hazards,
  });

  final String id;
  final String name;
  final String region;
  final double distanceKm;
  final int hairpinCount;
  final int maxElevationM;
  final int maxGradientPercent;
  final Difficulty difficulty;
  final String weatherAdvisory;
  final List<String> landmarks;
  final List<GhatHazard> hazards;
}

const List<GhatRoute> sampleGhatRoutes = [
  GhatRoute(
    id: 'kodaikanal',
    name: 'Kodaikanal Ghat Road (SH-156)',
    region: 'Tamil Nadu • Western Ghats',
    distanceKm: 48.0,
    hairpinCount: 22,
    maxElevationM: 2133,
    maxGradientPercent: 11,
    difficulty: Difficulty.moderate,
    weatherAdvisory: 'Light fog expected after 4 PM near Silver Cascade.',
    landmarks: [
      'Fuel Station — Batlagundu Base',
      'Silver Cascade Viewpoint (km 40)',
      'Forest Checkpost & Rest Area',
      'Kodaikanal Govt. Hospital',
    ],
    hazards: [
      GhatHazard(
        title: 'Hairpin Bend #14',
        distanceMeters: 200,
        instruction: 'Blind left turn — horn and keep left.',
        recommendedSpeedKmh: 20,
        recommendedGear: '2nd Gear',
        isHairpin: true,
      ),
      GhatHazard(
        title: 'Steep Descent Zone',
        distanceMeters: 450,
        instruction: 'Use engine braking. Avoid riding the brakes.',
        recommendedSpeedKmh: 30,
        recommendedGear: '2nd Gear',
        isDescent: true,
      ),
      GhatHazard(
        title: 'Fog & Wet Patch',
        distanceMeters: 300,
        instruction: 'Switch on fog lamps and maintain extra distance.',
        recommendedSpeedKmh: 25,
        recommendedGear: '2nd Gear',
      ),
    ],
  ),
  GhatRoute(
    id: 'valparai',
    name: 'Valparai 40 Hairpin Ghat',
    region: 'Tamil Nadu • Anamalai Hills',
    distanceKm: 36.5,
    hairpinCount: 40,
    maxElevationM: 1193,
    maxGradientPercent: 14,
    difficulty: Difficulty.steep,
    weatherAdvisory: 'Wildlife crossing zone — slow down near bends 15–28.',
    landmarks: [
      'Aliyar Dam Checkpost',
      'Monkey Falls Rest Stop',
      'Loam’s Viewpoint',
      'Valparai Primary Health Centre',
    ],
    hazards: [
      GhatHazard(
        title: 'Hairpin Bend #22',
        distanceMeters: 150,
        instruction: 'Very tight uphill switchback. Yield to climbing traffic.',
        recommendedSpeedKmh: 15,
        recommendedGear: '1st Gear',
        isHairpin: true,
      ),
      GhatHazard(
        title: 'Elephant Crossing Warning',
        distanceMeters: 350,
        instruction: 'Reduce speed and avoid honking near wildlife.',
        recommendedSpeedKmh: 20,
        recommendedGear: '2nd Gear',
      ),
      GhatHazard(
        title: 'Continuous Downhill',
        distanceMeters: 600,
        instruction: 'Shift down early to prevent brake fade.',
        recommendedSpeedKmh: 25,
        recommendedGear: '2nd Gear',
        isDescent: true,
      ),
    ],
  ),
  GhatRoute(
    id: 'ooty-kotagiri',
    name: 'Kotagiri – Ooty Hill Section',
    region: 'Tamil Nadu • Nilgiris',
    distanceKm: 28.0,
    hairpinCount: 12,
    maxElevationM: 2240,
    maxGradientPercent: 8,
    difficulty: Difficulty.easy,
    weatherAdvisory: 'Clear morning visibility; cool mist after sunset.',
    landmarks: [
      'Mettupalayam Fuel & Tire Check',
      'Kodanad Viewpoint Junction',
      'Kotagiri Town Hospital',
    ],
    hazards: [
      GhatHazard(
        title: 'Hairpin Bend #6',
        distanceMeters: 250,
        instruction: 'Wide sweep bend — watch for oncoming buses.',
        recommendedSpeedKmh: 25,
        recommendedGear: '2nd Gear',
        isHairpin: true,
      ),
      GhatHazard(
        title: 'Slope Descent',
        distanceMeters: 400,
        instruction: 'Maintain steady speed using engine braking.',
        recommendedSpeedKmh: 35,
        recommendedGear: '3rd Gear',
        isDescent: true,
      ),
    ],
  ),
];
