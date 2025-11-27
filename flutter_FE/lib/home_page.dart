import 'package:flutter/material.dart';
import 'place.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Place>> futurePlaces;

  @override
  void initState() {
    super.initState();

    // Dữ liệu cục bộ để hiển thị chắc chắn trên Web
    futurePlaces = Future.delayed(Duration(seconds: 1), () {
      return [
        Place(
          id: 1,
          name: "Eiffel Tower",
          imageUrl: "https://cms.junglebosstours.com/assets/7c680225-77ed-4bdb-a4a8-93c5f39f29dc?format=webp",
          description: "Famous landmark in Paris",
          rating: 4.7,
        ),
        Place(
          id: 2,
          name: "Colosseum",
          imageUrl: "https://nld.mediacdn.vn/291774122806476800/2024/7/20/a2-1721447716223479677828.png",
          description: "Historic amphitheater in Rome",
          rating: 4.5,
        ),
        Place(
          id: 999,
          name: "New Place 1",
          imageUrl: "https://cms.junglebosstours.com/assets/7c680225-77ed-4bdb-a4a8-93c5f39f29dc?format=webp",
          description: "A newly added place",
          rating: 4.2,
        ),
        Place(
          id: 1000,
          name: "New Place 2",
          imageUrl: "https://nld.mediacdn.vn/291774122806476800/2024/7/20/a2-1721447716223479677828.png",
          description: "Another newly added place",
          rating: 4.5,
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.deepPurpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi Guy!',
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Where are you going next?',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 16),
                  // Search bar
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search your destination',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  // Tabs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTab('Hotels', Colors.orange[100]!, Icons.hotel),
                      _buildTab('Flights', Colors.pink[100]!, Icons.flight),
                      _buildTab('All', Colors.cyan[100]!, Icons.all_inclusive),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Popular Destinations',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),

            SizedBox(height: 8),

            // Popular Destinations
            Expanded(
              child: FutureBuilder<List<Place>>(
                future: futurePlaces,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting)
                    return Center(child: CircularProgressIndicator());

                  if (!snapshot.hasData || snapshot.data!.isEmpty)
                    return Center(child: Text("No data"));

                  final places = snapshot.data!;
                  return GridView.builder(
                    padding: EdgeInsets.all(16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: places.length,
                    itemBuilder: (context, i) {
                      var p = places[i];
                      return _buildDestinationCard(p);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String label, Color color, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18),
          SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildDestinationCard(Place place) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            place.imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Icon(Icons.favorite, color: Colors.red),
        ),
        Positioned(
          bottom: 8,
          left: 8,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    place.name,
                    style: TextStyle(color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.star, color: Colors.yellow, size: 16),
                Text('${place.rating.toStringAsFixed(1)}', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
