import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';

class ExpiryScreen extends StatefulWidget {
  const ExpiryScreen({Key? key}) : super(key: key);

  @override
  _ExpiryScreenState createState() => _ExpiryScreenState();
}

class _ExpiryScreenState extends State<ExpiryScreen> {
  int _currentIndex = 0;
  bool _reminderEnabled = true;
  String _currentFilter = 'All';

  // Sample data for expiry products
  final List<Map<String, dynamic>> _expiryProducts = [
    {
      'name': 'Vitamin C Serum',
      'category': 'Serum',
      'expiry': 'Expired: 10 March 2025',
      'status': 'expired', // expired, warning, ok
    },
    {
      'name': 'Hyaluronic Acid Moisturizer',
      'category': 'Moisturizer',
      'expiry': 'Expires in: 15 days',
      'status': 'warning',
    },
    {
      'name': 'Gentle Facial Cleanser',
      'category': 'Cleanser',
      'expiry': 'Expires: 15 July 2025',
      'status': 'ok',
    },
    {
      'name': 'Niacinamide Serum',
      'category': 'Serum',
      'expiry': 'Expires: 20 August 2025',
      'status': 'ok',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F0F4),
      appBar: AppBar(
        title: const Text(
          'SkinZ',
          style: TextStyle(
            color: Color(0xFFE69DB8),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFFE69DB8)),
          onPressed: () {
            // Implement menu functionality
          },
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              image: const DecorationImage(
                image: AssetImage('assets/images/user_avatar.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Expiry Alert Title
              const Text(
                'Expiry Alert',
                style: TextStyle(
                  color: Color(0xFFE69DB8),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Filter Row
              Row(
                children: [
                  const Text(
                    'Filter:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 10),
                  _buildFilterButton('All'),
                  const SizedBox(width: 10),
                  _buildFilterButton('Expires Soon'),
                ],
              ),

              const SizedBox(height: 20),

              // Product List
              Expanded(
                child: ListView.builder(
                  itemCount: _expiryProducts.length,
                  itemBuilder: (context, index) {
                    // Filter products if needed
                    if (_currentFilter == 'Expires Soon' &&
                        _expiryProducts[index]['status'] == 'ok') {
                      return const SizedBox.shrink();
                    }

                    return _buildExpiryProductItem(
                      _expiryProducts[index]['name'],
                      _expiryProducts[index]['category'],
                      _expiryProducts[index]['expiry'],
                      _expiryProducts[index]['status'],
                    );
                  },
                ),
              ),

              // Reminder Toggle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Reminder: 14 days before expiry',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  Switch(
                    value: _reminderEnabled,
                    onChanged: (value) {
                      setState(() {
                        _reminderEnabled = value;
                      });
                    },
                    activeColor: const Color(0xFFE69DB8),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE69DB8),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          // Add new product
        },
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildFilterButton(String text) {
    final bool isSelected = _currentFilter == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentFilter = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE69DB8) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE69DB8), width: 1),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFFE69DB8),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildExpiryProductItem(
    String name,
    String category,
    String expiry,
    String status,
  ) {
    Color statusColor;
    Widget statusIndicator;

    if (status == 'expired') {
      statusColor = Colors.red;
      statusIndicator = Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
      );
    } else if (status == 'warning') {
      statusColor = Colors.orange;
      statusIndicator = Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Colors.orange,
          shape: BoxShape.circle,
        ),
      );
    } else {
      statusColor = Colors.green;
      statusIndicator = Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Colors.green,
          shape: BoxShape.circle,
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: statusColor.withOpacity(0.3), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  category,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 5),
                Text(
                  expiry,
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          statusIndicator,
        ],
      ),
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
          _buildNavItem(
            'Home',
            'assets/images/home_icon.png',
            _currentIndex == 0,
            0,
          ),
          _buildNavItem(
            'Schedule',
            'assets/images/schedule_icon.png',
            _currentIndex == 1,
            1,
          ),
          _buildNavItem(
            'Me',
            'assets/images/profile_icon.png',
            _currentIndex == 2,
            2,
          ),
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

        if (index == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const CalendarScreen()),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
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
