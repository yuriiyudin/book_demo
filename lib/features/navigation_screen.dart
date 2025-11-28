import 'package:books_app_yudin/core/common/widgets/custom_app_bar.dart';
import 'package:books_app_yudin/features/books/presentation/screens/popular_books_screen.dart';
import 'package:books_app_yudin/features/favorites/presentation/view/favorites_books_screen.dart';
import 'package:books_app_yudin/features/search/presentation/view/search_screen.dart';
import 'package:flutter/material.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> with RouteAware {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    PopulaBooksScreen(),
    FavoritesBooksScreen(),
    SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Popular'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        ],
      ),
      appBar: CustomAppBar(),
      body: _screens[_currentIndex],
    );
  }
}
