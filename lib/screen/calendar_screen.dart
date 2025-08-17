import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Tambahkan import ini untuk DateFormat
import 'profile_screen.dart';
import 'home_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _currentIndex = 1;
  DateTime _selectedDate = DateTime.now();
  String _currentView = 'Month';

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
              // Month and Year Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('MMMM yyyy').format(_selectedDate),
                    style: const TextStyle(
                      color: Color(0xFFE69DB8),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Toggle View (Month/Week)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        _buildViewToggleButton('Month', 'Month'),
                        _buildViewToggleButton('Week', 'Week'),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Calendar Days Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildDayHeader('Sun'),
                  _buildDayHeader('Mon'),
                  _buildDayHeader('Tue'),
                  _buildDayHeader('Wed'),
                  _buildDayHeader('Thu'),
                  _buildDayHeader('Fri'),
                  _buildDayHeader('Sat'),
                ],
              ),

              const SizedBox(height: 10),

              // Calendar Grid
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1,
                  ),
                  itemCount: 35, // 5 weeks
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    // Generate dates for the current month
                    final DateTime firstDayOfMonth = DateTime(
                      _selectedDate.year,
                      _selectedDate.month,
                      1,
                    );
                    final int startWeekday =
                        firstDayOfMonth.weekday % 7; // 0 for Sunday

                    // Adjust index for starting day of the month
                    final int adjustedIndex = index - startWeekday;
                    final DateTime date = firstDayOfMonth.add(
                      Duration(days: adjustedIndex),
                    );

                    // Check if the date is in the current month
                    final bool isCurrentMonth =
                        date.month == _selectedDate.month;

                    // Check if this is today's date
                    final bool isToday =
                        date.year == DateTime.now().year &&
                        date.month == DateTime.now().month &&
                        date.day == DateTime.now().day;

                    // Check if this is the selected date
                    final bool isSelected =
                        date.year == _selectedDate.year &&
                        date.month == _selectedDate.month &&
                        date.day == _selectedDate.day;

                    return GestureDetector(
                      onTap: () {
                        if (isCurrentMonth) {
                          setState(() {
                            _selectedDate = date;
                          });
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color:
                              isSelected
                                  ? const Color(0xFFE69DB8)
                                  : isToday
                                  ? const Color(0xFFE69DB8).withOpacity(0.2)
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            isCurrentMonth ? date.day.toString() : '',
                            style: TextStyle(
                              color:
                                  isSelected
                                      ? Colors.white
                                      : isCurrentMonth
                                      ? Colors.black
                                      : Colors.grey.shade300,
                              fontWeight:
                                  isToday || isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Selected Date Display
              Text(
                DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate),
                style: const TextStyle(
                  color: Color(0xFFE69DB8),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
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

              const SizedBox(height: 10),

              // Morning Routine Items
              Expanded(
                child: ListView.builder(
                  itemCount: _morningRoutineItems.length,
                  itemBuilder: (context, index) {
                    return _buildRoutineItem(
                      _morningRoutineItems[index]['name'],
                      _morningRoutineItems[index]['category'],
                      _morningRoutineItems[index]['frequency'],
                      _morningRoutineItems[index]['isCompleted'],
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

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

              const SizedBox(height: 10),

              // Night Routine Items
              SizedBox(
                height: 80,
                child: ListView.builder(
                  itemCount: _nightRoutineItems.length,
                  itemBuilder: (context, index) {
                    return _buildRoutineItem(
                      _nightRoutineItems[index]['name'],
                      _nightRoutineItems[index]['category'],
                      _nightRoutineItems[index]['frequency'],
                      _nightRoutineItems[index]['isCompleted'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildDayHeader(String day) {
    return SizedBox(
      width: 30,
      child: Text(
        day,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildViewToggleButton(String label, String view) {
    final bool isSelected = _currentView == view;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentView = view;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE69DB8) : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildRoutineItem(
    String name,
    String category,
    String frequency,
    bool isCompleted,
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
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  isCompleted ? const Color(0xFF9AE6B4) : Colors.grey.shade300,
            ),
            child:
                isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 20)
                    : null,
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
