import 'package:flutter/material.dart';
import 'package:task_for_training_1/FavoritesScreen.dart';
import 'package:task_for_training_1/home_page.dart';
import 'package:task_for_training_1/mobel/favorite.dart';
import 'package:task_for_training_1/product_model.dart';
import 'package:task_for_training_1/splash_screen.dart';
import 'package:provider/provider.dart';

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;

void main() {
  runApp(MaterialApp(home: SplashScreen(), debugShowCheckedModeBanner: false));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      Home_Page(),
      FavoritesScreen(),
    ];
    void onItemTapped(int index) {
      setState(() {
        _selectedIndex = index;
      });
    }

    return ChangeNotifierProvider(
      create: (context) {
        return favorite();
      },
      child: Scaffold(
        body: screens[_selectedIndex],
        backgroundColor: Colors.white,
        bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: const Color.fromARGB(255, 100, 100, 100),
          type: BottomNavigationBarType.shifting,
          backgroundColor: Color.fromARGB(255, 255, 255, 255),
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFF006699),
          onTap: onItemTapped,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Favorites',
            ),
          ],
        ),
      ),
    );
  }
}
