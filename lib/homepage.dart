import 'package:flutter/material.dart';
import 'detailpage.dart';
import 'notificationpage.dart';
import 'morepage.dart';
import 'authpage.dart';
import 'historypage.dart';

class Restaurant {
  final String name;
  final String address;
  final String timing;
  final String image;
  final String description;
  final double rating;

  Restaurant({
    required this.name,
    required this.address,
    required this.timing,
    required this.image,
    required this.description,
    required this.rating, 
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

        late TextEditingController _searchController;
        late FocusNode _searchFocusNode;

  static const Color bgColor = Color(0xFF2B2B2B);
  static const Color cardColor = Color(0xFF3A3A3A);
  static const Color primaryColor = Color(0xFFFFA726);

  final List<Restaurant> restaurants = [
    Restaurant(
      name: 'Sea Grill of Merrick Park',
      address: '4250 Salzedo Street\nSuite 1425 Coral Gables, FL 33146',
      timing: '11:30 AM - 11:00 PM',
      image: 'assets/image_1.jpg',
      description:
          'Sea Grill is a premium seafood restaurant offering the finest fresh '
          'catch, signature cocktails, and an elegant dining atmosphere.',
      rating: 4,    
    ),
    Restaurant(
      name: 'Hotel de Russie',
      address: '3913 NE 163rd St\nNorth Miami Beach, FL 33160',
      timing: '11:30 AM - 11:00 PM',
      image: 'assets/image_2.jpg',
      description:
          'Sea Grill is a premium seafood restaurant offering the finest fresh '
          'catch, signature cocktails, and an elegant dining atmosphere.',
      rating: 3,    
    ),
        Restaurant(
      name: 'Hotel Lungarno',
      address: '140 Seaport Blvd\nBoston, MA 02210',
      timing: '12:00 PM - 10:00 PM',
      image: 'assets/image_3.jpg',
       description:
            ' A sophisticated, art-focused hotel '
            'catch, signature cocktails, and an elegant dining atmosphere.'
            'Ponte Vecchio, curated art collections, and a refined, intimate, '
            'atmosphere.',
      rating: 4,      
    ),
    Restaurant(
      name: 'Il San Pietro di Positano',
      address: '444 Brickell Ave\nMiami, FL 33131',
      timing: '11:00 AM - 11:00 PM',
      image: 'assets/image_4.jpg',
      description:
            ' A dramatic, five-star cliffside property known for its '
            'exclusive beach access, lush gardens, Michelin-starred dining,'
            'and panoramic Mediterranean views. ',
      rating: 2,
    ),
    Restaurant(
      name: 'Forestis Dolomites',
      address: '4525 Collins Ave\nMiami Beach, FL 33140',
      timing: '5:00 PM - 11:00 PM',
      image: 'assets/image_5.jpg',
      description:
            'A serene, eco-conscious luxury '
            'mountain resort blending modern architecture with nature, offering'
            'panoramic views of the Dolomites, a world-class spa, and farm-to- '
            'table dining.',
      rating: 5,
    ),
    Restaurant(
      name: 'Hotel Moresco',
      address: '700 S Miami Ave\nMiami, FL 33130',
      timing: '4:00 PM - 12:00 AM',
      image: 'assets/image_6.jpg',
      description:
            ' A charming, intimate boutique hotel near '
            'Piazzale Roma, characterized by elegant Moorish-inspired decor, a'
            'quiet garden courtyard, and exceptional, personalized service. ',
      rating: 3,
    ),
    Restaurant(
      name: 'The Sense Experience Resort',
      address: '270 Biscayne Blvd Way\nMiami, FL 33131',
      timing: '12:00 PM - 11:30 PM',
      image: 'assets/image_7.jpg',
      description:
            'An immersive natureresort in Maremma, located within a 5-hectare pine forest'
            'overlooking the Gulf of Follonica, blending modern design with aromatic gardens. ',
      rating: 4,
    ),
    Restaurant(
      name: 'Hotel Eden Roc ',
      address: '11 Washington Ave\nMiami Beach, FL 33139',
      timing: '11:30 AM - 10:00 PM',
      image: 'assets/image_8.jpg', 
      description:
            'A family-run, luxury hotel offering '
            'breathtaking views of the Amalfi coast, featuring spacious balconies,'
            'a sun-drenched pool, and close proximity to the town center.',
      rating: 4,
    ),
    Restaurant(
      name: 'Château Monfort',
      address: '801 Brickell Ave\nMiami, FL 33131',
      timing: '5:00 PM - 12:00 AM',
      image: 'assets/image_9.jpg',
      description:
            ' A fairytale-themed, boutique hotel '
            'located near the Duomo, featuring whimsical room designs inspired'
            'by famous operas and fairy tales, combined with modern comforts.',
      rating: 3,
    ),
    Restaurant(
      name: 'Turin Palace Hotel',
      address: '150 S Miami Ave\nMiami, FL 33130',
      timing: '12:00 PM - 11:00 PM',
      image: 'assets/image_10.jpg',
      description:
            ' A restored historic luxury hotel near the '
            'train station, known for its elegant, classical style, a panoramic'
            'rooftop terrace, and high-end spa facilities. ' ,
      rating: 2,          
    ),
  ];
 
 List<Restaurant> filteredRestaurants = [];

     bool showSearch = false;

    List<String> searchHistory = [
      'Turin Palace Hotel',
      'A fairytale-themed, boutique hotel',
      'Château Monfort',
    ];

 
@override
void dispose() {
  _searchController.dispose();
  _searchFocusNode.dispose();
  super.dispose();
}
@override
void initState() {
  super.initState();
  _searchController = TextEditingController();
  _searchFocusNode = FocusNode();

  filteredRestaurants = restaurants;
}

void _searchRestaurants(String query) {
  setState(() {
    if (query.isEmpty) {
      filteredRestaurants = restaurants;
    } else {
      filteredRestaurants = restaurants
          .where((restaurant) =>
              restaurant.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  });
}


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
  onWillPop: () async {
    // Navigate to AuthPage and remove all previous pages
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const AuthPage()), // <-- your Auth page class
      (route) => false,
    );
    return false; // Prevent default back behavior
  },
  child:

    Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                  children: [
                    _header(context),
                    const SizedBox(height: 16),
                    _discountBanner(),
                  const SizedBox(height: 20),
                  _sectionTitle('Our Restaurants'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 310,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredRestaurants.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                 restaurant: filteredRestaurants[index],
                                ),
                              ),
                            );
                          },
                         child: _restaurantCard(filteredRestaurants[index]),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  _sectionTitle('Your Savings'),
                  const SizedBox(height: 10),
                  _savingsCard(),
                ],
              ),
            ),
            _bottomNav(context),
          ],
        ),
      ),
    ),
    );
  }

Widget _header(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Welcome to ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            Text(
              'Tablo',
              style: const TextStyle(
                color: primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: showSearch
                  ? TextField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      style: const TextStyle(color: Colors.white),

                      decoration: InputDecoration(
                        hintText: 'Search restaurants',
                        filled: true,
                        fillColor: bgColor,
                        prefixIcon:
                            const Icon(Icons.search, color: Colors.grey),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              showSearch = false;
                              _searchController.clear();
                              filteredRestaurants = restaurants; 
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (value) {
                        if (value.isNotEmpty &&
                            !searchHistory.contains(value)) {
                          setState(() {
                            searchHistory.insert(0, value);
                          });
                        }
                      },
                    onChanged: (value) {
                      _searchRestaurants(value);
                      if (value.isEmpty) {
                        filteredRestaurants = restaurants;
                      }
                    },
                    )
                  : GestureDetector(
                      onTap: () {
                        setState(() {
                          showSearch = true;
                        });

                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          _searchFocusNode.requestFocus();
                        });
                      },
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.search, color: Colors.grey, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Search',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),

            const SizedBox(width: 12),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MorePage(),
                  ),
                );
              },
              child: const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
            ),
          ],
        ),
        if (showSearch) ...[
          const SizedBox(height: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: searchHistory.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    const Icon(Icons.history, color: Colors.grey, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      item,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ],
    ),
  );
}



  Widget _discountBanner() {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: const DecorationImage(
          image: AssetImage('assets/frame_2.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.45),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Text(
            'DISCOUNT 20%',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: primaryColor,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _restaurantCard(Restaurant restaurant) {
    return Container(
      width: 230,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              restaurant.image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  restaurant.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  restaurant.address,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 12),
                Text(
                  restaurant.timing,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                _buildRatingStars(restaurant.rating),

              ],
            ),
          ),

        ],
      ),
    );
  }
               Widget _buildRatingStars(double rating) {
  int filledStars = rating.floor();

  return Row(
    children: List.generate(5, (index) {
      return Icon(
        index < filledStars ? Icons.star : Icons.star_border,
        color: index < filledStars ? primaryColor : Colors.grey,
        size: 14,
      );
    }),
  );
}


  Widget _savingsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: const [
          Text(
            '20 dollars',
            style: TextStyle(
              color: primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 10),
          Text(
            'on your recent bookings',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
  Widget _bottomNav(BuildContext context) {
    return Container(
      height: 60,
      color: cardColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.home, color: primaryColor),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NotificationPage(),
                ),
              );
            },
            child: const Icon(Icons.notifications_none, color: Colors.grey),
          ),

                      IconButton(
              icon: const Icon(Icons.history, color: Colors.grey),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HistoryPage()),
                );
              },
            ),
          IconButton(
  icon: const Icon(Icons.more_horiz, color: Colors.grey),
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MorePage()),
    );
  },
),

        ],
      ),
    );
  }
}
