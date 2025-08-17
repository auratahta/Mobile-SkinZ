import 'package:flutter/material.dart';
import 'home_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;

  const ProfileScreen({Key? key, this.userName = 'Pookie'}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _selectedSkinType = '';
  int _currentIndex = 2; // 'Me' tab active

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFADCEA), // Light pink background
      body: SafeArea(
        child: Column(
          children: [
            // Hello bubble
            _buildHelloBubble(),

            // Main form card
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'About you',
                          style: TextStyle(
                            fontFamily: 'Nobile',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE69DB8),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildTextField('username'),
                        const SizedBox(height: 10),
                        const Text(
                          'date of birth',
                          style: TextStyle(
                            fontFamily: 'Nobile',
                            fontSize: 12,
                            color: Color(0xFFE69DB8),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Expanded(flex: 2, child: _buildTextField('day')),
                            const SizedBox(width: 5),
                            Expanded(flex: 4, child: _buildTextField('month')),
                            const SizedBox(width: 5),
                            Expanded(flex: 3, child: _buildTextField('year')),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _buildTextField('email'),
                        const SizedBox(height: 10),
                        _buildTextField('phone number'),
                        const SizedBox(height: 10),

                        // Skin type section
                        const Text(
                          'Skin type',
                          style: TextStyle(
                            fontFamily: 'Nobile',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE69DB8),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildSkinTypeButton(
                                  'Dry',
                                  'assets/images/Dry.png',
                                ),
                                const SizedBox(width: 10),
                                _buildSkinTypeButton(
                                  'Normal',
                                  'assets/images/Normal.png',
                                ),
                                const SizedBox(width: 10),
                                _buildSkinTypeButton(
                                  'Oily',
                                  'assets/images/Oily.png',
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildSkinTypeButton(
                                  'Combination',
                                  'assets/images/Combination.png',
                                ),
                                const SizedBox(width: 10),
                                _buildSkinTypeButton(
                                  'Acne',
                                  'assets/images/Acne.png',
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Save button
                        Center(
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Profile updated successfully!',
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE69DB8),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(100, 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              'SAVE',
                              style: TextStyle(
                                fontFamily: 'Nobile',
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // Hello bubble with avatar
  Widget _buildHelloBubble() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFE69DB8),
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hello, ${widget.userName}!',
              style: const TextStyle(
                fontFamily: 'Nobile',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Text(
                widget.userName.isNotEmpty
                    ? widget.userName[0].toUpperCase()
                    : "P",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE69DB8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Bottom navigation bar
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
            'assets/images/2.png',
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
        if (index == _currentIndex)
          return; // Jangan navigasi jika sudah di halaman yang sama

        if (index == 0) {
          // Navigasi ke HomeScreen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else if (index == 1) {
          // Navigasi ke ScheduleScreen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        } else if (index == 2) {
          // Navigasi ke ProfileScreen (halaman saat ini)
          // Tidak perlu navigasi karena sudah di halaman Profile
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

  // Simple TextField
  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400], fontFamily: 'Nobile'),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: const Color(0xFFE69DB8).withOpacity(0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Color(0xFFE69DB8)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  // Skin type selection button
  Widget _buildSkinTypeButton(String type, String imagePath) {
    final bool isSelected = _selectedSkinType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSkinType = type;
        });
      },
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              border:
                  isSelected
                      ? Border.all(color: const Color(0xFFE69DB8), width: 3)
                      : null,
              boxShadow:
                  isSelected
                      ? [
                        BoxShadow(
                          color: const Color(0xFFE69DB8).withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ]
                      : null,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            type,
            style: TextStyle(
              fontFamily: 'Nobile',
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? const Color(0xFFE69DB8) : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
