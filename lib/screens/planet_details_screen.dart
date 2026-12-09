import 'package:flutter/material.dart';
import '../models/planet.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final Planet planet;
  const PlanetDetailsScreen({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stacked Header Component (Image + Gradient + Back Button + Titles)
            SizedBox(
              height: 180,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Header Background Image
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
                          Colors.black54,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),

                  // Top Navigation Bar (Back Button + Centered Planet Name)
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back Circular Red Button
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: const Color(0xFFE53935),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),

                            // Planet Name Centered
                            Text(
                              planet.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            // Empty space for balance
                            const SizedBox(width: 40),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Bottom Header Title (e.g. Earth: Our Blue Marble)
                  Positioned(
                    left: 20,
                    bottom: 12,
                    child: Text(
                      planet.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Planet Image Display
            Center(
              child: SizedBox(
                height: 220,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Image.asset(
                    planet.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // About Section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    planet.about,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Facts Section formatted as per design diagram
                  _FactItem(
                    label: 'Distance from Sun (km)',
                    value: planet.distanceFromSun,
                  ),
                  _FactItem(
                    label: 'Length of Day (hours)',
                    value: planet.dayLength,
                  ),
                  _FactItem(
                    label: 'Orbital Period (Earth years)',
                    value: planet.orbitalPeriod,
                  ),
                  _FactItem(
                    label: 'Radius (km)',
                    value: planet.radius,
                  ),
                  _FactItem(
                    label: 'Mass (kg)',
                    value: planet.mass,
                  ),
                  _FactItem(
                    label: 'Gravity (m/s²)',
                    value: planet.gravity,
                  ),
                  _FactItem(
                    label: 'Surface Area (km²)',
                    value: planet.surfaceArea,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FactItem extends StatelessWidget {
  final String label;
  final String value;
  const _FactItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 15, height: 1.6),
          children: [
            TextSpan(
              text: '$label : ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
