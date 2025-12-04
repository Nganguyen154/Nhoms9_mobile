import 'package:flutter/material.dart';
import 'package:applamdep/UI/Main/Home.dart';
import 'package:applamdep/UI/profile/profile_screen.dart';
import 'package:applamdep/UI/collection/collection_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),      // Tab 0
    CollectionScreen(),     // Collection
    Placeholder(),     // Booking
    Placeholder(),     // Discover
    ProfileScreen(),   // Tab 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---------------- BODY GIỮ LẠI UI CỦA HOME ----------------
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // ---------------- FLOATING AI BUTTON ----------------
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.pinkAccent.withOpacity(0.4),
              blurRadius: 18,
              spreadRadius: 2,
            )
          ],
        ),
        child: FloatingActionButton(
          elevation: 0,
          backgroundColor: const Color(0xFFF25278),
          child: const Icon(Icons.auto_awesome, size: 28, color: Colors.white),
          onPressed: () {
            // TODO: AI assistant action
          },
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // ---------------- BOTTOM NAVIGATION BAR ----------------
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 6, bottom: 20),
        decoration: const BoxDecoration(
          color: Color(0xFFF5F5F5),
          border: Border(top: BorderSide(color: Color(0xFFE0E2E5))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _bottomItem(Icons.home, "Home", 0),
            _bottomItem(Icons.grid_view, "Collection", 1),
            _bottomItem(Icons.calendar_today, "Booking", 2),
            _bottomItem(Icons.explore_outlined, "Discover", 3),
            _bottomItem(Icons.person_outline, "Profile", 4),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // -------------------- BOTTOM NAV ITEM ------------------------
  // ------------------------------------------------------------

  Widget _bottomItem(IconData icon, String label, int index) {
    bool active = _currentIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 24,
            color: active ? const Color(0xFFF25278) : const Color(0xFF8F929C),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color:
              active ? const Color(0xFFF25278) : const Color(0xFF8F929C),
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
