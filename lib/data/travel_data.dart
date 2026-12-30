import 'package:material_ui/material_ui.dart';

import '../models/destination.dart';
import '../models/dish.dart';
import '../models/hotel.dart';
import '../models/travel_info.dart';

/// Realistic, topic-specific sample data for a Bangladesh travel explorer.
abstract final class TravelData {
  static const String cityName = 'Bangladesh';
  static const String country = 'Bangladesh';

  static const List<Destination> destinations = [
    Destination(
      id: 'coxs-bazar-beach',
      name: "Cox's Bazar Beach",
      city: "Cox's Bazar, Chattogram Division",
      tag: 'Beach',
      rating: 4.9,
      description:
          'The world’s longest natural sea beach, stretching in a golden arc along the Bay of Bengal.',
      history:
          'Named after Captain Hiram Cox, a British officer who supervised the resettlement '
          'of Burmese refugees here in the 18th century, Cox’s Bazar is Bangladesh’s best-known '
          'seaside destination. The beach runs for roughly 120 kilometres, with soft sand, '
          'casuarina groves and fishing villages dotted along the coast.',
      entryFee: 'Free',
      bestTime: 'November – February',
      openingHours: 'Always open',
      icon: Icons.beach_access,
      colors: [Color(0xFF81D4FA), Color(0xFF0277BD)],
      highlights: [
        'Inani Beach',
        'Himchari National Park',
        'Sunset at Laboni Point',
      ],
    ),
    Destination(
      id: 'sajek-valley',
      name: 'Sajek Valley',
      city: 'Bandarban, Chittagong Hill Tracts',
      tag: 'Hills',
      rating: 4.8,
      description:
          'A hilltop valley above the clouds, home to the indigenous Lushei, Chakma and Marma communities.',
      history:
          'Sajek sits around 1,800 feet above sea level near the border with India and takes its '
          'name from the Sajek River below. Long accessible only by rough tracks, it has become '
          'one of Bangladesh’s most loved hill destinations, with bamboo cottages, pine forests '
          'and viewpoints that fill with mist at sunrise.',
      entryFee: '৳300 permit (approx.)',
      bestTime: 'October – January',
      openingHours: 'Daytime access',
      icon: Icons.landscape,
      colors: [Color(0xFFAED581), Color(0xFF33691E)],
      highlights: [
        'Sunrise viewpoint',
        'Konglak Para village',
        'Hill-tribe homestays',
      ],
    ),
    Destination(
      id: 'srimangal-tea',
      name: 'Srimangal Tea Gardens',
      city: 'Moulvibazar, Sylhet Division',
      tag: 'Nature',
      rating: 4.7,
      description:
          'Rolling tea estates, lemon groves and the famous seven-layer tea of Sylhet.',
      history:
          'Srimangal is the tea capital of Bangladesh, where commercial tea cultivation began '
          'in the 1850s under British planters. The green hills around the town are dotted with '
          'estates and tea stalls serving "megalaya" — a seven-layer tea made by pouring tea, '
          'milk and foam in distinct bands.',
      entryFee: 'Free · garden entry around ৳100',
      bestTime: 'November – March',
      openingHours: '6:00 AM – 5:00 PM',
      icon: Icons.park,
      colors: [Color(0xFFC5E1A5), Color(0xFF558B2F)],
      highlights: [
        'Lawachara National Park',
        'Seven-layer tea',
        'Tea garden walks',
      ],
    ),
    Destination(
      id: 'sundarbans',
      name: 'The Sundarbans',
      city: 'Khulna Division',
      tag: 'Forest',
      rating: 4.8,
      description:
          'The world’s largest mangrove forest and the home of the Royal Bengal Tiger.',
      history:
          'Shared with India, the Bangladeshi part of the Sundarbans is a UNESCO World Heritage '
          'Site woven from tidal rivers and dense mangrove canals. The forest is steeped in the '
          'legend of Bonbibi, the guardian spirit of the forest, and supports boat safaris from '
          'Khulna and Mongla.',
      entryFee: '৳500 permit (approx.)',
      bestTime: 'November – February',
      openingHours: 'Daytime boat tours',
      icon: Icons.eco,
      colors: [Color(0xFFA5D6A7), Color(0xFF1B5E20)],
      highlights: [
        'Royal Bengal Tiger',
        'Bonbibi shrine',
        'Mangrove boat safari',
      ],
    ),
    Destination(
      id: 'old-dhaka-heritage',
      name: 'Old Dhaka Heritage',
      city: 'Old Dhaka, Dhaka Division',
      tag: 'Heritage',
      rating: 4.6,
      description:
          'Ahsan Manzil and the bustling lanes of Old Dhaka, layered with Nawabi and Mughal history.',
      history:
          'Ahsan Manzil, the grand "Pink Palace" beside the Buriganga River, was completed in '
          '1872 and became the residence of the Nawabs of Dhaka. Nearby Lalbagh Fort was begun in '
          '1678, while the old city’s Shakhari Bazar and rickshaw-filled streets preserve centuries '
          'of everyday life.',
      entryFee: '৳100 (Ahsan Manzil)',
      bestTime: 'October – March',
      openingHours: '10:00 AM – 5:00 PM',
      icon: Icons.account_balance,
      colors: [Color(0xFFFFAB91), Color(0xFFAD1457)],
      highlights: [
        'Ahsan Manzil',
        'Lalbagh Fort',
        'Shakhari Bazar',
      ],
    ),
    Destination(
      id: 'kuakata-beach',
      name: 'Kuakata Sea Beach',
      city: 'Patuakhali, Barishal Division',
      tag: 'Beach',
      rating: 4.7,
      description:
          'A wide, gentle beach where you can watch both sunrise and sunset over the Bay of Bengal.',
      history:
          'Known as "Sagar Kanya" — daughter of the sea — Kuakata takes its name from the kua '
          'trees that once grew along the shore. Its calm waters and wide sands are cherished by '
          'Bengali and Rakhine communities, and the beach is one of the few places in Bangladesh '
          'where both sunrise and sunset are visible over the water.',
      entryFee: 'Free',
      bestTime: 'November – February',
      openingHours: 'Always open',
      icon: Icons.beach_access,
      colors: [Color(0xFFFFCC80), Color(0xFFEF6C00)],
      highlights: [
        'Sunrise and sunset',
        'Fakir Bari shrine',
        'Rakhine villages',
      ],
    ),
  ];

  static const List<Hotel> hotels = [
    Hotel(
      name: 'The Peninsula Chittagong',
      area: 'Chandgaon, Chattogram',
      category: 'Luxury',
      pricePerNight: 12000,
      stars: 5,
      rating: 4.7,
      description:
          'A landmark city hotel near the airport, with comfortable rooms and several dining options.',
      amenities: ['Free Wi-Fi', 'Pool', 'Restaurant', 'Gym'],
      icon: Icons.apartment,
      color: Color(0xFF00695C),
    ),
    Hotel(
      name: 'Sheraton Dhaka',
      area: 'Gulshan, Dhaka',
      category: 'Luxury',
      pricePerNight: 18500,
      stars: 5,
      rating: 4.8,
      description:
          'An upscale stay in the diplomatic area, close to offices, cafés and the city’s best restaurants.',
      amenities: ['Free Wi-Fi', 'Pool', 'Spa', 'Restaurant'],
      icon: Icons.hotel,
      color: Color(0xFF1565C0),
    ),
    Hotel(
      name: 'Sea Pearl Beach Resort & Spa',
      area: "Cox's Bazar",
      category: 'Mid-range',
      pricePerNight: 9500,
      stars: 4,
      rating: 4.6,
      description:
          'A beachfront resort with sea-view rooms, a swimming pool and easy access to the shore.',
      amenities: ['Beach view', 'Pool', 'Restaurant', 'Free Wi-Fi'],
      icon: Icons.beach_access,
      color: Color(0xFFEF6C00),
    ),
    Hotel(
      name: 'Sajek Valley View Resort',
      area: 'Bandarban',
      category: 'Mid-range',
      pricePerNight: 4500,
      stars: 4,
      rating: 4.5,
      description:
          'Hillside cottages with misty morning views and simple, hearty local meals.',
      amenities: ['Hill view', 'Free Wi-Fi', 'Restaurant'],
      icon: Icons.landscape,
      color: Color(0xFF2E7D32),
    ),
    Hotel(
      name: 'Hotel Agrabad',
      area: 'Agrabad, Chattogram',
      category: 'Budget',
      pricePerNight: 2200,
      stars: 3,
      rating: 4.2,
      description:
          'A long-running, good-value hotel in the heart of Chattogram’s business district.',
      amenities: ['Free Wi-Fi', 'Restaurant', 'Laundry'],
      icon: Icons.business,
      color: Color(0xFF4527A0),
    ),
    Hotel(
      name: 'Sylhet Tea Garden Guesthouse',
      area: 'Srimangal, Sylhet',
      category: 'Budget',
      pricePerNight: 1800,
      stars: 3,
      rating: 4.4,
      description:
          'A cosy guesthouse among tea bushes, perfect for an early morning walk with a cup of chai.',
      amenities: ['Garden', 'Breakfast', 'Free Wi-Fi'],
      icon: Icons.home,
      color: Color(0xFF6D4C41),
    ),
  ];

  static const List<Dish> dishes = [
    Dish(
      name: 'Kacchi Biryani',
      localName: 'কাচ্চি বিরিয়ানি',
      category: 'Meals',
      price: 450,
      description:
          'Fragrant basmati rice layered with marinated mutton, potatoes and warm spices, served with borhani.',
      whereToTry: 'Old Dhaka & Chattogram',
      icon: Icons.local_dining,
      color: Color(0xFFD84315),
      tags: ['Signature dish', 'Filling'],
    ),
    Dish(
      name: 'Ilish (Hilsa) Curry',
      localName: 'ইলিশ',
      category: 'Meals',
      price: 800,
      description:
          'The national fish of Bangladesh, steamed or fried in a mustard gravy; best during the monsoon.',
      whereToTry: 'Barishal & Sylhet',
      icon: Icons.soup_kitchen,
      color: Color(0xFF00897B),
      tags: ['National fish', 'Seasonal'],
    ),
    Dish(
      name: 'Bhuna Khichuri',
      localName: 'ভুনা খিচুড়ি',
      category: 'Meals',
      price: 250,
      description:
          'A hearty rice-and-lentil dish roasted with spices, often served with fried fish and egg.',
      whereToTry: 'Dhaka & rural eateries',
      icon: Icons.ramen_dining,
      color: Color(0xFFEF6C00),
      tags: ['Comfort food', 'Vegetarian option'],
    ),
    Dish(
      name: 'Seven-Layer Tea',
      localName: 'সাত রঙের চা',
      category: 'Drinks',
      price: 120,
      description:
          'The famous Srimangal tea poured in seven distinct layers of tea, milk and froth.',
      whereToTry: 'Srimangal tea stalls',
      icon: Icons.local_cafe,
      color: Color(0xFF6D4C41),
      tags: ['Sylheti classic', 'No alcohol'],
    ),
    Dish(
      name: 'Fuchka & Chotpoti',
      localName: 'ফুচকা · চটপটি',
      category: 'Street Food',
      price: 80,
      description:
          'Crispy filled puffs and a spicy chickpea-and-onion mix — the classic Bangladeshi street snack.',
      whereToTry: 'Dhaka & Chattogram streets',
      icon: Icons.kebab_dining,
      color: Color(0xFFC62828),
      tags: ['Street food', 'Spicy'],
    ),
    Dish(
      name: 'Mishti',
      localName: 'মিষ্টি',
      category: 'Dessert',
      price: 180,
      description:
          'Soft milk-based sweets such as chamcham and rasmalai, soaked in cardamom syrup.',
      whereToTry: 'Old Dhaka sweet shops',
      icon: Icons.icecream,
      color: Color(0xFFF9A825),
      tags: ['Sweet', 'Vegetarian'],
    ),
  ];

  static const List<WeatherInfo> weather = [
    WeatherInfo(
      season: 'Winter',
      months: 'Nov – Feb',
      temperature: '12 – 25°C',
      note: 'Pleasant and dry — peak season for beaches and the Sundarbans.',
      icon: Icons.ac_unit,
      colors: [Color(0xFFB3E5FC), Color(0xFF0277BD)],
    ),
    WeatherInfo(
      season: 'Summer',
      months: 'Mar – May',
      temperature: '28 – 38°C',
      note: 'Hot and humid; start early and keep hydrated.',
      icon: Icons.wb_sunny,
      colors: [Color(0xFFFFCC80), Color(0xFFEF6C00)],
    ),
    WeatherInfo(
      season: 'Monsoon',
      months: 'Jun – Sep',
      temperature: '25 – 32°C',
      note: 'Heavy rain makes the hills lush, but roads can flood.',
      icon: Icons.umbrella,
      colors: [Color(0xFF90CAF9), Color(0xFF1565C0)],
    ),
    WeatherInfo(
      season: 'Autumn',
      months: 'Oct – Nov',
      temperature: '24 – 32°C',
      note: 'Warm and festive — great for tea gardens and the coast.',
      icon: Icons.local_florist,
      colors: [Color(0xFFFFAB91), Color(0xFFBF360C)],
    ),
  ];

  static const List<TravelRule> travelRules = [
    TravelRule(
      title: 'Carry your ID',
      detail:
          'Foreign visitors should keep a passport copy handy; domestic travellers carry a national ID.',
      icon: Icons.description,
    ),
    TravelRule(
      title: 'Dress modestly',
      detail: 'Cover shoulders and knees at mosques, temples and in rural villages.',
      icon: Icons.home_outlined,
    ),
    TravelRule(
      title: 'Remove your shoes',
      detail: 'Take off shoes before entering homes, mosques and temples.',
      icon: Icons.favorite_border,
    ),
    TravelRule(
      title: 'Use bKash or Nagad',
      detail: 'Mobile banking is everywhere, but keep cash for markets, ferries and hill tracks.',
      icon: Icons.payments,
    ),
    TravelRule(
      title: 'Bargain politely',
      detail: 'Agree on a rickshaw or CNG fare before you ride, and haggle gently at bazaars.',
      icon: Icons.attach_money,
    ),
    TravelRule(
      title: 'Respect Friday prayers',
      detail: 'Many shops pause around midday on Fridays, so plan errands accordingly.',
      icon: Icons.access_time_outlined,
    ),
    TravelRule(
      title: 'Carry an umbrella',
      detail: 'Sudden showers are common outside the dry season — a compact umbrella helps.',
      icon: Icons.umbrella,
    ),
    TravelRule(
      title: 'Accept a chai',
      detail: 'Tea is a gesture of welcome in Sylhet and across the country — say yes when offered.',
      icon: Icons.local_cafe,
    ),
  ];

  static const List<EmergencyContact> emergencyContacts = [
    EmergencyContact(
      name: 'National Emergency',
      number: '999',
      detail: 'Police, fire & ambulance, toll-free',
      icon: Icons.local_police,
      color: Color(0xFF1565C0),
    ),
    EmergencyContact(
      name: 'Fire & Ambulance',
      number: '999',
      detail: 'Fire service and emergency medical',
      icon: Icons.local_fire_department,
      color: Color(0xFFC62828),
    ),
    EmergencyContact(
      name: 'Tourist Police',
      number: '01320-000888',
      detail: 'Assistance for travellers',
      icon: Icons.support_agent,
      color: Color(0xFF2E7D32),
    ),
    EmergencyContact(
      name: 'Health Helpline',
      number: '16263',
      detail: 'Government health information',
      icon: Icons.local_hospital,
      color: Color(0xFF6A1B9A),
    ),
  ];
}
