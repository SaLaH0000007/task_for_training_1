import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_for_training_1/main.dart';
import './model/Favorite.dart';
import 'model/screens.dart';

class FavoritesScreen extends StatefulWidget {
  FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  _FavoritesScreenState();

  @override
  Widget build(BuildContext context) {
    return Consumer<Favorite>(
      builder: (context, favoriteP, child) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Color(0xFF006699),
            elevation: 0,
            centerTitle: true,
            toolbarHeight: screenHeight(context) * 0.1,

            // custom leading to match the circular back button in the design
            title: Text(
              'Favorite',
              style: TextStyle(
                fontFamily: "Inter",
                color: Colors.white,
                fontSize: (screenWidth(context) * 0.07),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          body: favoriteP.isEmpty()
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Your Favorite is empty",
                        style: TextStyle(
                          fontSize: screenWidth(context) * 0.06,
                          color: Color(0xFF005887),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.all(
                          screenHeight(context) * 0.04,
                        ),
                        child: Container(
                          height: screenHeight(context) * 0.06,
                          width: screenWidth(context) * 0.5,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF006699),
                              shadowColor: Colors.transparent,
                            ),
                            onPressed: () {
                              Provider.of<NavProvider>(
                                context,
                                listen: false,
                              ).changeIndex(0);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Shopping",
                                  style: TextStyle(
                                    fontSize: screenWidth(context) * 0.06,
                                    color: Colors.white,
                                  ),
                                ),
                                Icon(
                                  Icons.shopping_cart,
                                  color: Colors.white,
                                  size: screenWidth(context) * 0.06,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Consumer<Favorite>(
                  builder: (context, favorite, child) {
                    return ListView.builder(
                      itemCount: favorite.items.length,

                      itemBuilder: (context, index) {
                        return Center(
                          child: ListTile(
                            title: Container(
                              height: screenHeight(context) * 0.14,
                              width: screenWidth(context) * 0.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsetsDirectional.only(
                                      start: screenWidth(context) * 0.02,
                                    ),
                                    padding: EdgeInsetsDirectional.all(
                                      screenWidth(context) * 0.02,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Color(0xC3474747),
                                        width: .9,
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                      shape: BoxShape.rectangle,
                                    ),
                                    alignment: Alignment.center,
                                    width: screenWidth(context) * 0.3,
                                    child: Image.network(
                                      "${favorite.items[index].image}",
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsetsDirectional.only(
                                      start: screenWidth(context) * 0.02,
                                    ),
                                    width: screenWidth(context) * 0.5,
                                    height: screenHeight(context) * 0.14,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "${favorite.items[index].title}",
                                          softWrap: true,
                                          overflow: TextOverflow.visible,
                                          maxLines: 2,
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize:
                                                (screenWidth(context) * 0.057),
                                          ),
                                        ),

                                        Container(
                                          height: screenHeight(context) * 0.04,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                "\$${favorite.items[index].price.toString()}",
                                                style: TextStyle(
                                                  fontFamily: "Inter",
                                                  fontSize:
                                                      (screenWidth(context) *
                                                      0.04),
                                                ),
                                              ),
                                              Container(
                                                margin:
                                                    EdgeInsetsDirectional.only(
                                                      end:
                                                          screenWidth(context) *
                                                          0.02,
                                                    ),
                                                width:
                                                    screenWidth(context) * 0.1,
                                                child: IconButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        overlayColor:
                                                            Colors.redAccent,

                                                        backgroundColor:
                                                            Colors.transparent,
                                                        shadowColor:
                                                            Colors.transparent,
                                                      ),
                                                  onPressed: () {
                                                    favorite.remove(
                                                      favorite.items[index],
                                                    );
                                                  },
                                                  icon: Icon(
                                                    Icons
                                                        .delete_outline_rounded,
                                                    color: Color(0xFF9A0000),
                                                    size:
                                                        (screenWidth(context) *
                                                        0.05),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        );
      },
    );
  }
}
