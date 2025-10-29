import 'package:flutter/material.dart';
import 'package:task_for_training_1/FavoritesScreen.dart';
import 'package:task_for_training_1/home_page.dart';
import 'package:task_for_training_1/model/Favorite.dart';
import 'package:task_for_training_1/splash_screen.dart';
import 'package:provider/provider.dart';
import 'CartScreen.dart';
import 'model/Cart.dart';
import 'model/screens.dart';

double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;
final List<Widget> screens = [Home_Page(), FavoritesScreen(), CartScreen()];

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Cart()),
        ChangeNotifierProvider(create: (_) => Favorite()),
        ChangeNotifierProvider(create: (_) => NavProvider()),
      ],
      child: MaterialApp(
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final nav = Provider.of<NavProvider>(context);
    // void onItemTapped(int index) {
    //   setState(() {
    //     screenContext.setScreen(_selectedIndex);
    //   });

    //}

    return Scaffold(
      body: screens[nav.currentIndex],
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: const Color.fromARGB(255, 100, 100, 100),
        type: BottomNavigationBarType.shifting,
        backgroundColor: Color.fromARGB(255, 255, 255, 255),
        currentIndex: nav.currentIndex,
        selectedItemColor: const Color(0xFF006699),
        onTap: (index) => nav.changeIndex(index),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: "Home",
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.favorite),
                Positioned(
                  child: Provider.of<Favorite>(context).items.isEmpty
                      ? Container()
                      : Container(
                          width: screenWidth(context) * 0.032,
                          height: screenHeight(context) * 0.022,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child:
                                Provider.of<Favorite>(context).items.length > 9
                                ? Text(
                                    "9+",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: screenWidth(context) * 0.024,
                                    ),
                                  )
                                : Text(
                                    "${Provider.of<Favorite>(context).items.length}",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: screenWidth(context) * 0.03,
                                    ),
                                  ),
                          ),
                        ),
                  right: 0,
                  top: 0,
                ),
              ],
            ),
            label: 'Favorites',
            tooltip: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),
                Positioned(
                  child: Provider.of<Cart>(context).items.isEmpty
                      ? Container()
                      : Container(
                          width: screenWidth(context) * 0.032,
                          height: screenHeight(context) * 0.022,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Provider.of<Cart>(context).itemCount > 9
                                ? Text(
                                    "9+",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: screenWidth(context) * 0.024,
                                    ),
                                  )
                                : Text(
                                    "${Provider.of<Cart>(context).itemCount}",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: screenWidth(context) * 0.03,
                                    ),
                                  ),
                          ),
                        ),
                  right: 0,
                  top: 0,
                ),
              ],
            ),
            label: 'Cart',
            tooltip: "Cart",
          ),
        ],
      ),
    );
  }
}
