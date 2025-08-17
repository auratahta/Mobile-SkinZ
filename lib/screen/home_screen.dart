import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'routine_screen.dart';
import 'expiry_screen.dart';
import 'calendar_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Gradient Background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Colors.pink.withOpacity(0.1),
                    Colors.purple.withOpacity(0.1),
                  ],
                ),
              ),
            ),

            // Main Content
            Column(
              children: [
                // AppBar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.menu, color: Color(0xFFE69DB8)),
                        onPressed: () {
                          // Implement menu functionality
                        },
                      ),
                      Text(
                        'SkinZ',
                        style: TextStyle(
                          color: Color(0xFFE69DB8),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/1.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable Content
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      // Greeting
                      const Text(
                        'Hello, bub!',
                        style: TextStyle(
                          color: Color(0xFFE69DB8),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Routine Reminder Card
                      _buildFeatureCard(
                        icon: 'assets/images/clock.png',
                        label: 'Routine Reminder',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RoutineScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // Expiry Alert Card
                      _buildFeatureCard(
                        icon: 'assets/images/book.png',
                        label: 'Expiry Alert',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ExpiryScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // Best Pick Button
                      _buildBestPickSection(),

                      const SizedBox(height: 20),

                      // Best Pick Detailed Information
                      _buildBestPickDetailSection(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildFeatureCard({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            // Icon Container
            Container(
              width: 100,
              height: 100,
              margin: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(child: Image.asset(icon, width: 50, height: 50)),
            ),

            const SizedBox(height: 15),

            // Label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: Colors.pink[600],
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBestPickSection() {
    return GestureDetector(
      onTap: () {
        // Implement Best Pick navigation or action
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFE69DB8),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text(
            'Best Pick',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBestPickDetailSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Best Pick Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.pink[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Best Pick',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Best ingredients recommendation, just for you!',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Niacinamide Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NIACINAMIDE',
                style: TextStyle(
                  color: Colors.pink[600],
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'All Skin Types',
                style: TextStyle(color: Colors.pink[300], fontSize: 16),
              ),

              const SizedBox(height: 15),

              Text(
                'Your Skin Concern:',
                style: TextStyle(
                  color: Colors.pink[600],
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children:
                    [
                          'Redness',
                          'Dehydrated',
                          'Hyperpigmentation',
                          'Uneven skin tone',
                        ]
                        .map(
                          (concern) => Chip(
                            label: Text(concern),
                            backgroundColor: Colors.pink.withOpacity(0.1),
                            labelStyle: TextStyle(color: Colors.pink[600]),
                          ),
                        )
                        .toList(),
              ),

              const SizedBox(height: 15),

              Text(
                'Why Niacinamide?',
                style: TextStyle(
                  color: Colors.pink[600],
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              ...[
                    'Reduces inflammation - Helps calm redness and irritation',
                    'Evens skin tone - Reduces hyperpigmentation and dark spots',
                    'Hydration retention - Helps skin maintain moisture levels',
                  ]
                  .asMap()
                  .entries
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${entry.key + 1}. ',
                            style: TextStyle(
                              color: Colors.pink[600],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem('Home', 'assets/images/1.png', _currentIndex == 0, 0),
          _buildNavItem(
            'Schedule',
            'assets/images/2png',
            _currentIndex == 1,
            1,
          ),
          _buildNavItem('Me', 'assets/images/3.png', _currentIndex == 2, 2),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    String label,
    String iconPath,
    bool isActive,
    int index,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });

        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CalendarScreen()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconPath,
            width: 24,
            height: 24,
            color: isActive ? const Color(0xFFE69DB8) : Colors.grey,
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              color: isActive ? const Color(0xFFE69DB8) : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
