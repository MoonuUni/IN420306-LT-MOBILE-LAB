import 'package:flutter/material.dart';

import 'camera_tab.dart';
import 'travel_tabs_screen.dart';
import 'user_form_screen.dart';

/// Step 1: Scaffold with AppBar, Drawer and a 3-item BottomNavigationBar.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  static const String studentName = 'Đỗ Văn Tuấn Tú';

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  static const List<Widget> _pages = [
    UserFormScreen(), // Home
    TravelTabsScreen(), // Search
    CameraTab(), // Camera
  ];

  static const List<String> _titles = ['Trang chủ', 'Tìm kiếm', 'Chụp ảnh'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${HomeShell.studentName} • ${_titles[_currentIndex]}'),
      ),
      drawer: _buildDrawer(context),
      // IndexedStack keeps each tab's state (e.g. typed form values).
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Camera'),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final items = <(IconData, String)>[
      (Icons.inbox, 'Hộp thư'),
      (Icons.mail, 'Chính'),
      (Icons.people, 'Mạng xã hội'),
      (Icons.local_offer, 'Khuyến mãi'),
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text(HomeShell.studentName),
            accountEmail: Text('sinhvien@dthu.edu.vn'),
            currentAccountPicture: CircleAvatar(
              child: Icon(Icons.person, size: 40),
            ),
          ),
          for (final (icon, label) in items)
            ListTile(
              leading: Icon(icon),
              title: Text(label),
              onTap: () {
                Navigator.pop(context); // close drawer
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Đã chọn: $label')),
                );
              },
            ),
        ],
      ),
    );
  }
}
