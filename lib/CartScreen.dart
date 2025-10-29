import 'package:flutter/material.dart';
import 'package:task_for_training_1/main.dart';
import 'package:task_for_training_1/product_model.dart';
import 'model/Cart.dart';
import 'home_page.dart';
import 'package:provider/provider.dart';

import 'model/screens.dart';

class CartScreen extends StatefulWidget {
  CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, cart, child) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Color(0xFF006699),
            elevation: 0,
            centerTitle: true,
            toolbarHeight: screenHeight(context) * 0.1,

            // custom leading to match the circular back button in the design
            title: Text(
              'Cart',
              style: TextStyle(
                fontFamily: "Inter",
                color: Colors.white,
                fontSize: (screenWidth(context) * 0.07),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          body: cart.items.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Your Cart is empty",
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
              : Padding(
                  padding: EdgeInsetsDirectional.only(
                    bottom: screenHeight(context) * 0.165,
                  ),
                  child: ListView.builder(
                    itemCount: cart.items.length,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    "${cart.items[index].image}",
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
                                        "${cart.items[index].title}",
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
                                              "\$${cart.items[index].price.toString()}",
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
                                              width: screenWidth(context) * 0.1,
                                              child: IconButton(
                                                style: ElevatedButton.styleFrom(
                                                  overlayColor:
                                                      Colors.redAccent,

                                                  backgroundColor:
                                                      Colors.transparent,
                                                  shadowColor:
                                                      Colors.transparent,
                                                ),
                                                onPressed: () {
                                                  cart.removeItem(index);
                                                },
                                                icon: Icon(
                                                  Icons.delete_outline_rounded,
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
                  ),
                ),

          bottomSheet: cart.items.isEmpty
              ? null
              : Container(
                  margin: EdgeInsetsDirectional.only(
                    bottom: screenHeight(context) * 0.00,
                    top: screenHeight(context) * 0.01,
                  ),
                  width: screenWidth(context) * 0.9,
                  height: screenHeight(context) * 0.15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: screenWidth(context) * 0.05,
                          end: screenWidth(context) * 0.05,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Total:",
                              style: TextStyle(
                                fontFamily: "Inter",
                                fontWeight: FontWeight.w600,
                                fontSize: (screenWidth(context) * 0.05),
                              ),
                            ),
                            Text(
                              "\$${cart.totalAmount.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontFamily: "Inter",
                                fontWeight: FontWeight.w600,
                                fontSize: (screenWidth(context) * 0.05),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight(context) * 0.01),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF006699),
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {},
                        child: Text(
                          "Checkout",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: (screenWidth(context) * 0.05),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
