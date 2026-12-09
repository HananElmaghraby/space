import 'package:flutter/material.dart';
import '../models/planet.dart';
import 'planet_details_screen.dart';

class PlanetCarouselScreen extends StatefulWidget {
  const PlanetCarouselScreen({super.key});

  @override
  State<PlanetCarouselScreen> createState() => _PlanetCarouselScreenState();
}

class _PlanetCarouselScreenState extends State<PlanetCarouselScreen> {
  int _index = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectPlanet(int index) {
    if (index >= 0 && index < planets.length) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToPrevious() {
    if (_index > 0) {
      _selectPlanet(_index - 1);
    }
  }

  void _goToNext() {
    if (_index < planets.length - 1) {
      _selectPlanet(_index + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final planet = planets[_index];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Stacked Header Component (Image + Gradient + Titles)
          SizedBox(
            height: 200,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image Background
                Image.asset(
                  'assets/images/earth.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
                // Gradient Overlay
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black45,
                        Colors.black,
                      ],
                    ),
                  ),
                ),
                // Top Center Title: Explore
                SafeArea(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: const Text(
                        'Explore',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                // Bottom Left Title: Which planet would you like to explore?
                Positioned(
                  left: 20,
                  bottom: 12,
                  child: const Text(
                    'Which planet\nwould you like to explore?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PageView for Planet Images (Scrolls Page By Page)
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: planets.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Image.asset(
                      planets[i].image,
                      fit: BoxFit.contain,
                    ),
                  ),
                );
              },
            ),
          ),

          // Planet Name with Circular Arrow Buttons (< Planet Name >)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Circular Arrow Button
                GestureDetector(
                  onTap: _goToPrevious,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: const Color(0xFFE53935),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),

                // Selected Planet Name
                Text(
                  planet.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                // Right Circular Arrow Button
                GestureDetector(
                  onTap: _goToNext,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: const Color(0xFFE53935),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Bottom Red Elevated Button: Explore {Planet}
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 4,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlanetDetailsScreen(planet: planet),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Explore ${planet.name}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
