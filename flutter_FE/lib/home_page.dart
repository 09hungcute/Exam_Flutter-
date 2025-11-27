import 'package:flutter/material.dart';
import 'place.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Place>> futurePlaces;
  List<Place> allPlaces = [];
  List<Place> displayedPlaces = [];

  String searchText = "";
  String selectedFilter = "All";
  int selectedIndex = 0; // BottomNavigationBar index

  @override
  void initState() {
    super.initState();

    futurePlaces = Future.delayed(Duration(seconds: 1), () {
      return [
        Place(
          id: 1,
          name: "Santorini",
          imageUrl: "https://images.pexels.com/photos/3601426/pexels-photo-3601426.jpeg?auto=compress",
          description: "Hotels",
          rating: 4.9,
        ),
        Place(
          id: 2,
          name: "Bali Beach",
          imageUrl: "https://images.pexels.com/photos/2583852/pexels-photo-2583852.jpeg?auto=compress",
          description: "Flights",
          rating: 4.8,
        ),
        Place(
          id: 3,
          name: "Kyoto Temple",
          imageUrl: "https://images.pexels.com/photos/462355/pexels-photo-462355.jpeg?auto=compress",
          description: "Hotels",
          rating: 4.7,
        ),
        Place(
          id: 4,
          name: "Swiss Alps",
          imageUrl: "https://images.pexels.com/photos/417074/pexels-photo-417074.jpeg?auto=compress",
          description: "Flights",
          rating: 4.9,
        ),
      ];
    }).then((data) {
      allPlaces = data;
      displayedPlaces = data;
      return data;
    });
  }

  void applyFilters() {
    List<Place> filtered = allPlaces;

    if (selectedFilter != "All") {
      filtered = filtered.where((p) => p.description == selectedFilter).toList();
    }

    if (searchText.isNotEmpty) {
      filtered = filtered.where((p) => p.name.toLowerCase().contains(searchText.toLowerCase())).toList();
    }

    setState(() => displayedPlaces = filtered);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          // Home Tab
          _buildHomeTab(),
          Center(child: Text("Search Page", style: TextStyle(fontSize: 22))),
          Center(child: Text("Trips Page", style: TextStyle(fontSize: 22))),
          Center(child: Text("Profile Page", style: TextStyle(fontSize: 22))),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.blueAccent, Colors.lightBlueAccent]),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello Traveler!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    )),
                SizedBox(height: 6),
                Text("Where do you want to explore today?",
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 16),
                // SEARCH BAR
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    onChanged: (value) {
                      searchText = value;
                      applyFilters();
                    },
                    decoration: InputDecoration(
                      hintText: 'Search destination...',
                      prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                // FILTER TABS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTab("Hotels", Colors.orange),
                    _buildTab("Flights", Colors.green),
                    _buildTab("All", Colors.blueAccent),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Popular Destinations",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          SizedBox(height: 8),
          Expanded(
            child: FutureBuilder(
              future: futurePlaces,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting)
                  return Center(child: CircularProgressIndicator());

                if (displayedPlaces.isEmpty)
                  return Center(child: Text("No results found"));

                return GridView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: displayedPlaces.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, i) {
                    return _buildDestinationCard(displayedPlaces[i]);
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTab(String label, Color color) {
    final bool isActive = (selectedFilter == label);

    return GestureDetector(
      onTap: () {
        selectedFilter = label;
        applyFilters();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        decoration: BoxDecoration(
          color: isActive ? color.withOpacity(0.8) : color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildDestinationCard(Place place) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Image.network(place.imageUrl,
              fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.1), Colors.black.withOpacity(0.6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            child: Row(
              children: [
                Text(
                  place.name,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 6),
                Icon(Icons.star, color: Colors.yellow, size: 16),
                Text(place.rating.toStringAsFixed(1), style: TextStyle(color: Colors.white)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
