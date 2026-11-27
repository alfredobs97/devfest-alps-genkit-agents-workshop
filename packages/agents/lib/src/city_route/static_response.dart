import 'package:agents/agents.dart';

LandmarkSearchResult searchStaticTurinLandmarks(LandmarkSearchInput input) {
  final area = input.area?.trim().toLowerCase();
  final interest = input.interest.trim().toLowerCase();

  final matches = _turinLandmarks.where((landmark) {
    final matchesArea = area == null || area.isEmpty || landmark.area.toLowerCase().contains(area);
    final matchesInterest = interest == 'any' || landmark.interests.contains(interest);
    return matchesArea && matchesInterest;
  }).toList();

  return LandmarkSearchResult(city: 'Turin', landmarks: matches);
}

final List<CityLandmark> _turinLandmarks = [
  CityLandmark(
    name: 'Piazza Castello & Palazzo Reale',
    area: 'Centro',
    interests: ['history', 'art'],
    estimatedMinutes: 75,
    highlight: 'Historic heart of Savoy-era Turin with royal gardens and arcades.',
  ),
  CityLandmark(
    name: 'Museo Egizio',
    area: 'Centro',
    interests: ['history', 'art'],
    estimatedMinutes: 120,
    highlight: 'World-renowned Egyptian museum housed in a Baroque palace.',
  ),
  CityLandmark(
    name: 'Piazza San Carlo',
    area: 'Centro',
    interests: ['history', 'food'],
    estimatedMinutes: 30,
    highlight: 'Turin\'s "living room", framed by twin Baroque churches and historic cafés.',
  ),
  CityLandmark(
    name: 'Mole Antonelliana & National Museum of Cinema',
    area: 'Centro',
    interests: ['cinema', 'views', 'art'],
    estimatedMinutes: 90,
    highlight: "Turin's iconic spire with a panoramic elevator and interactive cinema museum.",
  ),
  CityLandmark(
    name: 'Quadrilatero Romano & Porta Palatina',
    area: 'Quadrilatero Romano',
    interests: ['history', 'food'],
    estimatedMinutes: 45,
    highlight: 'Ancient Roman gate and narrow streets full of craft shops and wine bars.',
  ),
  CityLandmark(
    name: 'Mercato di Porta Palazzo',
    area: 'Quadrilatero Romano',
    interests: ['food', 'history'],
    estimatedMinutes: 45,
    highlight: "One of Europe's largest open-air markets, lively every morning.",
  ),
  CityLandmark(
    name: 'Piazza Vittorio Veneto',
    area: 'Po River',
    interests: ['views', 'food'],
    estimatedMinutes: 30,
    highlight: 'Vast porticoed square opening toward the Po River and the hills.',
  ),
  CityLandmark(
    name: 'Monte dei Cappuccini',
    area: 'Po River',
    interests: ['views', 'history'],
    estimatedMinutes: 40,
    highlight: 'Hilltop terrace across the Po with the best sunset view of the Mole and the Alps.',
  ),
  CityLandmark(
    name: 'Parco del Valentino & Borgo Medievale',
    area: 'Valentino',
    interests: ['parks', 'history', 'views'],
    estimatedMinutes: 75,
    highlight:
        'Riverside park with botanical gardens, Castello del Valentino, and a 19th-century medieval village.',
  ),
];
