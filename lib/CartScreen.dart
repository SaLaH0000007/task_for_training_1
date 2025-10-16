import 'package:flutter/material.dart';
import 'package:task_for_training_1/home_page.dart';
import 'package:task_for_training_1/main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_for_training_1/product_model.dart';

class CartScreen extends StatefulWidget {
  List<Product> cartItems = [];

  CartScreen({super.key, required this.cartItems});

  @override
  State<CartScreen> createState() => _CartScreenState(cartItems: cartItems);
}

class _CartScreenState extends State<CartScreen> {
  final List<Product> cartItems;

  void calculateTotalPrice() {
    double sum = 0;
    for (var item in cartItems) {
      sum += item.price;
    }
    setState(() {
      totalPrice = sum;
    });
  }

  @override
  void initState() {
    super.initState();
    calculateTotalPrice();
  }

  double totalPrice = 0;

  _CartScreenState({required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF006699),
        elevation: 0,
        centerTitle: true,
        toolbarHeight: screenHeight(context) * 0.1,
        // custom leading to match the circular back button in the design
        leading: cartItems.isEmpty
            ? null
            : Container(
                margin: EdgeInsets.only(left: screenWidth(context) * 0.027),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    side: const BorderSide(
                      color: Color.fromARGB(221, 255, 255, 255),
                      width: 3,
                    ),
                    shape: const CircleBorder(),
                    shadowColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.all(screenWidth(context) * 0.02),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: const Color.fromARGB(221, 255, 255, 255),
                    size: screenWidth(context) * 0.065,
                  ),
                ),
              ),
        title: Text(
          'Cart',
          style: TextStyle(
            fontFamily: "Inter",
            color: Colors.white,
            fontSize: (screenWidth(context) * 0.05).clamp(16.0, 22.0),
            fontWeight: FontWeight.w600,
          ),
        ),

        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              side: const BorderSide(
                color: Color.fromARGB(255, 255, 255, 255),
                width: 3,
              ),
              shape: const CircleBorder(),
              shadowColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              padding: EdgeInsets.all(screenWidth(context) * 0.02),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MyApp()),
              );
            },
            child: Icon(
              Icons.home_outlined,
              color: const Color.fromARGB(255, 255, 255, 255),
              size: screenWidth(context) * 0.065,
            ),
          ),
        ],
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // body: Center(
      //   child: Column(
      //     children: [
      //       SizedBox(height: screenHeight(context) * 0.02),
      //       Text(
      //         "${cart.length} Items in your Cart",
      //         style: TextStyle(
      //           fontSize: (screenWidth(context) * 0.06).clamp(18.0, 28.0),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: screenHeight(context) * 0.165,
              ),
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  print("$totalPrice");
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
                              child: Image.network("${cartItems[index].image}"),
                            ),
                            Container(
                              padding: EdgeInsetsDirectional.only(
                                start: screenWidth(context) * 0.02,
                              ),
                              width: screenWidth(context) * 0.5,
                              height: screenHeight(context) * 0.14,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "${cartItems[index].title}",
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    maxLines: 2,
                                    style: TextStyle(
                                      fontFamily: "Inter",
                                      fontSize: (screenWidth(context) * 0.057),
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
                                          "\$${cartItems[index].price.toString()}",
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize:
                                                (screenWidth(context) * 0.04),
                                          ),
                                        ),
                                        Container(
                                              margin: EdgeInsetsDirectional.only(
                                                end: screenWidth(context) * 0.02,),
                                              width: screenWidth(context) * 0.1,
                                          child: IconButton(
                                            style: ElevatedButton.styleFrom(
                                              overlayColor: Colors.redAccent,

                                              backgroundColor: Colors.transparent,
                                              shadowColor: Colors.transparent,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                cartItems.removeAt(index);
                                                calculateTotalPrice();
                                              });
                                            },
                                            icon: Icon(
                                              Icons.delete_outline_rounded,
                                              color: Color(0xFF9A0000),
                                              size: (screenWidth(context) * 0.05),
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

      bottomSheet: cartItems.isEmpty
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
                          "\$${totalPrice.toStringAsFixed(2)}",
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
  }
}
