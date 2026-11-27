import 'package:agents/agents.dart';

PlaceSearchResult searchStaticTurinPlaces(PlaceSearchInput input) {
  final category = input.category.trim().toLowerCase();
  final neighborhood = input.neighborhood?.trim().toLowerCase();
  final budget = input.budget?.trim().toLowerCase();

  final matches = _turinPlaces.where((place) {
    final matchesCategory = category == 'any' || place.category == category;
    final matchesNeighborhood =
        neighborhood == null ||
        neighborhood.isEmpty ||
        place.neighborhood.toLowerCase().contains(neighborhood);
    final matchesBudget = budget == null || budget.isEmpty || place.budget == budget;
    return matchesCategory && matchesNeighborhood && matchesBudget;
  }).toList();

  return PlaceSearchResult(city: 'Turin', places: matches);
}

final List<PlaceRecommendation> _turinPlaces = [
  PlaceRecommendation(
    name: 'Caffè Al Bicerin',
    category: 'cafe',
    neighborhood: 'Quadrilatero Romano',
    budget: 'medium',
    specialty: 'Original Bicerin (espresso, thick hot chocolate, and milk cream)',
    note: 'Historic 1763 café in Piazza della Consolata; tiny and iconic.',
  ),
  PlaceRecommendation(
    name: 'Caffè Mulassano',
    category: 'cafe',
    neighborhood: 'Centro',
    budget: 'medium',
    specialty: 'Tramezzini and vermouth',
    note: 'Art Nouveau café in Piazza Castello where tramezzini were invented.',
  ),
  PlaceRecommendation(
    name: 'Orso Laboratorio Caffè',
    category: 'cafe',
    neighborhood: 'San Salvario',
    budget: 'low',
    specialty: 'Specialty single-origin espresso and pour-over',
    note: 'Micro-roastery loved by locals for morning coffee.',
  ),
  PlaceRecommendation(
    name: 'Caffè San Carlo',
    category: 'cafe',
    neighborhood: 'Centro',
    budget: 'high',
    specialty: 'Classic Italian espresso, pastries, and aperitivo',
    note: 'Grand 19th-century gilded salon right on Piazza San Carlo.',
  ),
  PlaceRecommendation(
    name: 'Da Cianci Piola Caffè',
    category: 'restaurant',
    neighborhood: 'Quadrilatero Romano',
    budget: 'low',
    specialty: 'Tajarin, vitello tonnato, and Piedmontese home cooking',
    note: 'Lively traditional piola with generous portions and great prices.',
  ),
  PlaceRecommendation(
    name: 'Poormanger',
    category: 'restaurant',
    neighborhood: 'Centro',
    budget: 'low',
    specialty: 'Stuffed jacket potatoes with Piedmontese fillings',
    note: 'Fast, casual lunch spot near Via Po; good vegetarian options too.',
  ),
  PlaceRecommendation(
    name: 'Ristorante Porto di Savona',
    category: 'restaurant',
    neighborhood: 'Centro',
    budget: 'medium',
    specialty: 'Agnolotti del plin, brasato al Barolo, and bonet',
    note: 'Classic 1863 trattoria overlooking Piazza Vittorio Veneto.',
  ),
  PlaceRecommendation(
    name: 'Scannabue',
    category: 'restaurant',
    neighborhood: 'San Salvario',
    budget: 'medium',
    specialty: 'Modern Piedmontese dishes and curated local wines',
    note: 'Warm bistro in Largo Saluzzo; booking ahead is recommended.',
  ),
  PlaceRecommendation(
    name: 'Consorzio',
    category: 'restaurant',
    neighborhood: 'Quadrilatero Romano',
    budget: 'high',
    specialty: 'Seasonal Piedmontese cuisine and natural wines',
    note: 'Acclaimed contemporary osteria focused on small local producers.',
  ),
  PlaceRecommendation(
    name: 'Piola da Celso',
    category: 'restaurant',
    neighborhood: 'Vanchiglia',
    budget: 'low',
    specialty: 'Hand-rolled pasta and daily Piedmontese specials',
    note: 'Neighborhood favorite away from the main tourist squares.',
  ),
];
