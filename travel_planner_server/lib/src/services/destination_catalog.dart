import 'package:travel_planner_server/src/generated/protocol.dart';
import 'package:travel_planner_server/src/services/image_service.dart';

/// Curated destination catalog powering the Explore & Popular Vibes view.
class DestinationCatalog {
  static final List<DestinationInfo> allDestinations = [
    DestinationInfo(
      name: 'Goa',
      country: 'India',
      vibe: 'Beach',
      tagline:
          'Sun-drenched coastline, Portuguese heritage, and laid-back cafes',
      overview:
          'A coastal paradise blending golden beaches, historic churches in Old Goa, spice plantations, and vibrant sunset shacks.',
      bestTime: 'November to February',
      avgBudgetPerDayInr: 3500,
      rating: 4.8,
      reviewsLabel: '18k reviews',
      priceTier: '₹₹',
      highlights: [
        'Baga & Palolem',
        'Fontainhas Latin Quarter',
        'Chapora Fort',
      ],
      imageUrl: ImageService.curatedOrDefault('goa'),
    ),
    DestinationInfo(
      name: 'Jaipur',
      country: 'India',
      vibe: 'Cultural',
      tagline: 'The Pink City of royal forts, bazaars, and Rajasthani cuisine',
      overview:
          'Explore grand Rajput architecture, stepwells, vibrant textile markets, and heritage palaces across Rajasthan’s capital.',
      bestTime: 'October to March',
      avgBudgetPerDayInr: 3000,
      rating: 4.8,
      reviewsLabel: '15k reviews',
      priceTier: '₹₹',
      highlights: ['Amber Fort', 'Hawa Mahal', 'Johari Bazaar'],
      imageUrl: ImageService.curatedOrDefault('jaipur'),
    ),
    DestinationInfo(
      name: 'Leh Ladakh',
      country: 'India',
      vibe: 'Mountain',
      tagline:
          'High-altitude passes, turquoise lakes, and tranquil monasteries',
      overview:
          'Dramatic Himalayan landscapes featuring Pangong Lake, Nubra Valley dunes, and centuries-old Buddhist monasteries.',
      bestTime: 'May to September',
      avgBudgetPerDayInr: 4500,
      rating: 4.9,
      reviewsLabel: '10k reviews',
      priceTier: '₹₹₹',
      highlights: ['Pangong Tso', 'Nubra Valley', 'Thiksey Monastery'],
      imageUrl: ImageService.curatedOrDefault('leh ladakh'),
    ),
    DestinationInfo(
      name: 'Manali',
      country: 'India',
      vibe: 'Mountain',
      tagline:
          'Snow-capped peaks, pine valleys, and Himalayan adventure sports',
      overview:
          'A popular hill station in the Himalayas offering snow-capped peaks, apple orchards, Old Manali cafes, and a gateway to adventure.',
      bestTime: 'March to June',
      avgBudgetPerDayInr: 3500,
      rating: 4.7,
      reviewsLabel: '12k reviews',
      priceTier: '₹₹',
      highlights: ['Rohtang Pass', 'Solang Valley Ski', 'Old Manali Cafes'],
      imageUrl: ImageService.curatedOrDefault('manali'),
    ),
    DestinationInfo(
      name: 'Mumbai',
      country: 'India',
      vibe: 'Nightlife',
      tagline:
          'Cosmopolitan seafronts, Art Deco boulevards, and late-night eats',
      overview:
          'India’s financial and entertainment capital featuring Marine Drive, historic Kala Ghoda galleries, street food, and rooftop nightlife.',
      bestTime: 'November to February',
      avgBudgetPerDayInr: 4200,
      rating: 4.7,
      reviewsLabel: '22k reviews',
      priceTier: '₹₹₹',
      highlights: ['Marine Drive', 'Gateway of India', 'Bandra & Colaba'],
      imageUrl: ImageService.curatedOrDefault('mumbai'),
    ),
    DestinationInfo(
      name: 'Varanasi',
      country: 'India',
      vibe: 'Cultural',
      tagline:
          'Ancient river ghats, sunrise boat rides, and spiritual heritage',
      overview:
          'One of the world’s oldest living cities, famed for evening Ganga Aarti at Dashashwamedh Ghat, silk weavers, and narrow temple lanes.',
      bestTime: 'October to March',
      avgBudgetPerDayInr: 2200,
      rating: 4.8,
      reviewsLabel: '14k reviews',
      priceTier: '₹',
      highlights: ['Dashashwamedh Ghat', 'Sarnath', 'Assi Ghat Sunrise'],
      imageUrl: ImageService.curatedOrDefault('varanasi'),
    ),
    DestinationInfo(
      name: 'Udaipur',
      country: 'India',
      vibe: 'Cultural',
      tagline:
          'Lakeside marble palaces, sunset boat cruises, and rooftop dining',
      overview:
          'Known as the City of Lakes, Udaipur pairs serene Lake Pichola reflections with royal courtyards and Mewar art.',
      bestTime: 'September to March',
      avgBudgetPerDayInr: 3800,
      rating: 4.9,
      reviewsLabel: '13k reviews',
      priceTier: '₹₹',
      highlights: ['City Palace', 'Lake Pichola', 'Bagore Ki Haveli'],
      imageUrl: ImageService.curatedOrDefault('udaipur'),
    ),
    DestinationInfo(
      name: 'Delhi',
      country: 'India',
      vibe: 'Food',
      tagline:
          'Mughal monuments, bustling spice markets, and iconic street food',
      overview:
          'A layered capital city combining centuries-old monuments in Old Delhi with leafy boulevards, museums, and legendary culinary walks.',
      bestTime: 'October to March',
      avgBudgetPerDayInr: 3000,
      rating: 4.7,
      reviewsLabel: '20k reviews',
      priceTier: '₹₹',
      highlights: ['Humayun’s Tomb', 'Chandni Chowk', 'Hauz Khas Village'],
      imageUrl: ImageService.curatedOrDefault('delhi'),
    ),
    DestinationInfo(
      name: 'Bengaluru',
      country: 'India',
      vibe: 'City',
      tagline:
          'Botanical gardens, craft coffee culture, and lively microbreweries',
      overview:
          'India’s Garden City and tech hub offering lush Lalbagh trails, historic palaces, indie bookstores, and modern dining.',
      bestTime: 'Year-round (Sept to Feb)',
      avgBudgetPerDayInr: 3400,
      rating: 4.6,
      reviewsLabel: '11k reviews',
      priceTier: '₹₹',
      highlights: [
        'Lalbagh Botanical Garden',
        'Cubbon Park',
        'Indiranagar Cafes',
      ],
      imageUrl: ImageService.curatedOrDefault('bengaluru'),
    ),
    DestinationInfo(
      name: 'Kerala',
      country: 'India',
      vibe: 'Beach',
      tagline: 'Emerald backwaters, misty Munnar tea hills, and spice coasts',
      overview:
          'Cruise tranquil Alleppey houseboats, wander Fort Kochi’s art cafes, and unwind amid emerald tea estates in the Western Ghats.',
      bestTime: 'September to March',
      avgBudgetPerDayInr: 3600,
      rating: 4.9,
      reviewsLabel: '16k reviews',
      priceTier: '₹₹',
      highlights: ['Alleppey Backwaters', 'Munnar Tea Hills', 'Fort Kochi'],
      imageUrl: ImageService.curatedOrDefault('kerala'),
    ),
    DestinationInfo(
      name: 'Rishikesh',
      country: 'India',
      vibe: 'Mountain',
      tagline: 'Himalayan foothills, river rafting, yoga retreats, and cafes',
      overview:
          'Nestled along the Ganges in Uttarakhand, Rishikesh blends riverside ashram calm with white-water rafting and cliffside cafes.',
      bestTime: 'February to May & Sept to Nov',
      avgBudgetPerDayInr: 2400,
      rating: 4.8,
      reviewsLabel: '11k reviews',
      priceTier: '₹',
      highlights: ['Laxman Jhula', 'Ganga Rafting', 'Triveni Ghat Aarti'],
      imageUrl: ImageService.curatedOrDefault('rishikesh'),
    ),
    DestinationInfo(
      name: 'Hyderabad',
      country: 'India',
      vibe: 'Food',
      tagline:
          'Charminar heritage, lakeside promenades, and world-famous biryani',
      overview:
          'A vibrant blend of Qutb Shahi monuments, Golconda Fort acoustics, Pearl markets, and the modern Hitech City skyline.',
      bestTime: 'October to February',
      avgBudgetPerDayInr: 2800,
      rating: 4.7,
      reviewsLabel: '9k reviews',
      priceTier: '₹₹',
      highlights: [
        'Charminar & Laad Bazaar',
        'Golconda Fort',
        'Salar Jung Museum',
      ],
      imageUrl: ImageService.curatedOrDefault('hyderabad'),
    ),
  ];

  /// Filters destinations by optional [vibe] and search [query].
  static List<DestinationInfo> filter({String? vibe, String? query}) {
    final normalizedVibe = vibe?.trim().toLowerCase();
    final normalizedQuery = query?.trim().toLowerCase();

    return allDestinations.where((d) {
      final matchesVibe =
          normalizedVibe == null ||
          normalizedVibe.isEmpty ||
          normalizedVibe == 'all' ||
          d.vibe.toLowerCase() == normalizedVibe;

      final matchesQuery =
          normalizedQuery == null ||
          normalizedQuery.isEmpty ||
          d.name.toLowerCase().contains(normalizedQuery) ||
          d.tagline.toLowerCase().contains(normalizedQuery) ||
          d.highlights.any((h) => h.toLowerCase().contains(normalizedQuery));

      return matchesVibe && matchesQuery;
    }).toList();
  }
}
