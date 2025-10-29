import 'package:flutter/material.dart';
import 'package:task_for_training_1/main.dart';
import 'package:task_for_training_1/model/Favorite.dart';
import 'product_model.dart';
import 'model/Cart.dart';
import 'package:provider/provider.dart';

class Item extends StatefulWidget {
  final Product item;

  const Item({super.key, required this.item});

  @override
  State<Item> createState() => _ItemState(item: item);
}

class _ItemState extends State<Item> {
  final Product item;

  _ItemState({required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<Cart>(context);
    final favorite = Provider.of<Favorite>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: screenWidth(context) * 1,
        height: screenHeight(context) * 0.61,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Color(0xFFCFCFCF),
          borderRadius: BorderRadius.all(
            Radius.circular(screenWidth(context) * 0.05),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            top: screenHeight(context) * 0.01,
            start: screenWidth(context) * 0.05,
            end: screenWidth(context) * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.network(
                item.image,
                height: screenHeight(context) * 0.4,
                width: screenWidth(context) * 0.8,
              ),

              Padding(
                padding: EdgeInsetsDirectional.only(
                  top: screenHeight(context) * 0.01,
                  start: screenWidth(context) * 0.03,
                  end: screenWidth(context) * 0.03,
                ),
                child: Column(
                  children: [
                    Text(
                      "${item.title}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: screenWidth(context) * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: screenWidth(context) * 0.006,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${item.rate}",
                            style: TextStyle(
                              fontSize: screenWidth(context) * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: screenWidth(context) * 0.06,
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "\$${item.price.toString()}",
                          style: TextStyle(
                            fontSize: screenWidth(context) * 0.052,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              clipBehavior: Clip.antiAlias,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(),

                              child: IconButton(
                                onPressed: () {
                                  favorite.add(item);
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  Icons.favorite_border,
                                  color: Colors.white,
                                  size: screenWidth(context) * 0.06,
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFE10000),
                                  shadowColor: Colors.transparent,
                                ),
                              ),
                            ),
                            Container(
                              clipBehavior: Clip.antiAlias,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(),

                              child: IconButton(
                                onPressed: () {
                                  favorite.add(item);
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  Icons.add_shopping_cart,
                                  color: Colors.white,
                                  size: screenWidth(context) * 0.06,
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF006698),
                                  shadowColor: Colors.transparent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      width: screenWidth(context) * 1,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          overlayColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          backgroundColor: Color(0xFF9A0000),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              screenWidth(context) * 0.05,
                            ),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Close",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth(context) * 0.04,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
  }
}
