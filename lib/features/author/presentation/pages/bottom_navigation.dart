import 'package:flutter/material.dart';
import 'package:library_management_system/features/author/presentation/pages/authors_page.dart';
import 'package:library_management_system/features/book/presentation/pages/books_page.dart'; // adjust import

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [AuthorsPage(), const BooksPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Authors'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Books'),
        ],
      ),
    );
  }
}
