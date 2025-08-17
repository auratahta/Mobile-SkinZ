import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({Key? key}) : super(key: key);

  @override
  _RoutineScreenState createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  int _currentIndex = 0;

  // Sample data for routine items
  final List<Map<String, dynamic>> _morningRoutineItems = [
    {
      'name': 'Facial Cleanser',
      'category': 'Cleanser',
      'frequency': 'Every day',
      'isCompleted': true,
    },
    {
      'name': 'Serum Exfoliating',
      'category': 'Serum',
      'frequency': 'Sunday, Friday',
      'isCompleted': false,
    },
    {
      'name': 'Moisturizer SPF 30',
      'category': 'Moisturizer',
      'frequency': 'Every day',
      'isCompleted': false,
    },
  ];

  final List<Map<String, dynamic>> _nightRoutineItems = [
    {
      'name': 'Makeup Remover',
      'category': 'Cleanser',
      'frequency': 'Every day',
      'isCompleted': false,
    },
    {
      'name': 'Makeup Remover',
      'category': 'Cleanser',
      'frequency': 'Every day',
      'isCompleted': false,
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
              // Routine Reminder Title
              const Text(
                'Routine Reminder',
                style: TextStyle(
                  color: Color(0xFFE69DB8),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Morning Routine Section
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD6E0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Morning Routine',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Morning Routine Items
              Expanded(
                flex: 3,
                child: ListView.builder(
                  itemCount: _morningRoutineItems.length,
                  itemBuilder: (context, index) {
                    return _buildRoutineItem(
                      _morningRoutineItems[index]['name'],
                      _morningRoutineItems[index]['category'],
                      _morningRoutineItems[index]['frequency'],
                      _morningRoutineItems[index]['isCompleted'],
                      index,
                      true,
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Night Routine Section
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFB5C7FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Night Routine',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Night Routine Items
              Expanded(
                flex: 2,
                child: ListView.builder(
                  itemCount: _nightRoutineItems.length,
                  itemBuilder: (context, index) {
                    return _buildRoutineItem(
                      _nightRoutineItems[index]['name'],
                      _nightRoutineItems[index]['category'],
                      _nightRoutineItems[index]['frequency'],
                      _nightRoutineItems[index]['isCompleted'],
                      index,
                      false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE69DB8),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          // Add new routine item
        },
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildRoutineItem(
    String name,
    String category,
    String frequency,
    bool isCompleted,
    int index,
    bool isMorning,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE69DB8).withOpacity(0.3),
          width: 1,
        ),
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
                  '$category • $frequency',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                if (isMorning) {
                  _morningRoutineItems[index]['isCompleted'] =
                      !_morningRoutineItems[index]['isCompleted'];
                } else {
                  _nightRoutineItems[index]['isCompleted'] =
                      !_nightRoutineItems[index]['isCompleted'];
                }
              });
            },
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isCompleted
                        ? const Color(0xFF9AE6B4)
                        : Colors.grey.shade300,
              ),
              child:
                  isCompleted
                      ? const Icon(Icons.check, color: Colors.white, size: 20)
                      : null,
            ),
          ),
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
