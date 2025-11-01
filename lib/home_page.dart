import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_for_training_1/main.dart';
import 'api_service.dart';
import 'itemDetils.dart';
import 'model/Cart.dart';
import 'model/Favorite.dart';
import 'product_model.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({super.key});

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page> {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    // final cart = Provider.of<Cart>(context);
    final List<Map<String, String>> brands = [
      {'name': 'H&M', 'image': 'assets/hm.png'},
      {'name': 'Zara', 'image': 'assets/zara.png'},
      {'name': 'Lacoste', 'image': 'assets/lacoste.png'},
      {'name': 'Ralph L', 'image': 'assets/ralph.png'},
      {'name': 'Pull & Bear', 'image': 'assets/pullbear.png'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        primary: true,
        animateColor: false,
        leadingWidth: screenWidth(context) * 0.17,
        toolbarHeight: screenHeight(context) * 0.1,

        leading: Container(
          width: screenWidth(context) * 0.0,
          padding: EdgeInsetsDirectional.only(
            start: screenWidth(context) * 0.03,
            top: screenHeight(context) * 0.006,
            end: screenWidth(context) * 0.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                "assets/logo.png",
                height: screenHeight(context) * 0.05,
              ),
              SizedBox(
                height: screenHeight(context) * 0.01,
                width: screenWidth(context) * 0.1,
              ),
            ],
          ),
        ),
        title: Text("Modee"),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: screenWidth(context) * 0.06,
          color: Color(0xDD000000),
        ),
        titleSpacing: 1,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              side: const BorderSide(color: Color(0xDD000000)),
              shape: const CircleBorder(),
              shadowColor: Colors.transparent,
              backgroundColor: Color(0xFFFBFDFC),
              padding: EdgeInsets.all(screenWidth(context) * 0.02),
            ),
            onPressed: () {},
            child: Icon(
              Icons.search,
              color: const Color(0xDD000000),
              size: screenWidth(context) * 0.065,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              side: const BorderSide(color: Color(0xDD000000)),
              shape: const CircleBorder(),
              shadowColor: Colors.transparent,
              backgroundColor: const Color(0xFFFBFDFC),
              padding: EdgeInsets.all(screenWidth(context) * 0.02),
            ),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => CartScreen()),
              // );
            },
            child: Icon(
              Icons.manage_accounts_rounded,
              color: const Color(0xDD000000),
              size: screenWidth(context) * 0.065,
            ),
          ),
        ],
      ),

      // ====== BODY ======
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(screenWidth(context) * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====== LOCATION CONTAINER ======
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth(context) * 0.01,
                  vertical: screenHeight(context) * 0.001,
                ),
                margin: EdgeInsets.all(screenWidth(context) * 0.01),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBFDFC),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(screenWidth(context) * 0.01),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade200,
                      ),
                      child: Icon(
                        Icons.location_on_outlined,
                        color: const Color(0xDD000000),
                        size: screenWidth(context) * 0.08,
                      ),
                    ),
                    SizedBox(width: screenWidth(context) * 0.02),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Send To',
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            'Brisbane, Queensland',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: screenWidth(context) * 0.035,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shadowColor: Colors.transparent,
                        backgroundColor: const Color(0xFF006699),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth(context) * 0.04,
                          vertical: screenHeight(context) * 0.014,
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        'Change',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth(context) * 0.035,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ====== BANNER ======
              SizedBox(height: screenHeight(context) * 0.01),
              SizedBox(
                height: screenHeight(context) * 0.22,
                width: screenWidth(context),
                child: Container(
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      fit: BoxFit.contain,
                      image: AssetImage("assets/img.png"),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: screenHeight(context) * 0.02),

              // ====== POPULAR BRAND TITLE ======
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: screenWidth(context) * 0.02,
                ),
                child: Text(
                  "Popular Brand",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: screenWidth(context) * 0.06,
                  ),
                ),
              ),

              SizedBox(height: screenHeight(context) * 0.015),

              // ====== HORIZONTAL BRAND LIST ======
              SizedBox(
                height: screenHeight(context) * 0.15,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: brands.length,
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth(context) * 0.02,
                  ),
                  itemBuilder: (context, index) {
                    final brand = brands[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) * 0.024,
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: screenHeight(context) * 0.1,
                            width: screenWidth(context) * 0.17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFE8E8E8),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(
                                screenWidth(context) * 0.0,
                              ),
                              child: Image.asset(
                                brand['image']!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          SizedBox(height: screenHeight(context) * 0.0067),





                          Text(
                            brand['name']!,
                            style: TextStyle(
                              fontSize: screenWidth(context) * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              FutureBuilder<List<Product>>(
                future: apiService.fetchProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    print('${snapshot.error}');
                    return Text('error: ${snapshot.error}');
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Text('Don\'n find any product');
                  }

                  final products = snapshot.data!;
                  return GridView.builder(
                    itemCount: products.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.65,
                        ),
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return Container(
                        width: screenWidth(context) * 1,
                        height: screenHeight(context) * 0.5,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                        child: InkWell(
                          overlayColor: MaterialStateProperty.all(
                            Colors.transparent,
                          ),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                scrollable: false,
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: Border.all(
                                  style: BorderStyle.none,

                                  color: Colors.transparent,
                                  width: 0,
                                ),
                                content: Item(item: product),
                                title: Text(
                                  product.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(15),
                                  ),
                                  child: Stack(
                                    children: [
                                      Image.network(
                                        product.image,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                      Container(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,

                                          children: [
                                            Consumer<Cart>(
                                              builder: (context, cart, child) {
                                                return ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        shape:
                                                            const CircleBorder(),
                                                        shadowColor:
                                                            Colors.transparent,
                                                        backgroundColor: Color(
                                                          0xFF006699,
                                                        ),
                                                        padding: EdgeInsets.all(
                                                          screenWidth(context) *
                                                              0.02,
                                                        ),
                                                      ),
                                                  onPressed: () {
                                                    cart.addItem(product);

                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        duration: Duration(
                                                          seconds: 1,
                                                        ),
                                                        padding: EdgeInsets.all(
                                                          screenWidth(context) *
                                                              0.02,
                                                        ),

                                                        behavior:
                                                            SnackBarBehavior
                                                                .floating,

                                                        backgroundColor: Color(
                                                          0xFF006699,
                                                        ),
                                                        content: Row(
                                                          children: [
                                                            Text(
                                                              'Added successfully into Cart ',
                                                              style: TextStyle(
                                                                fontSize:
                                                                    screenWidth(
                                                                      context,
                                                                    ) *
                                                                    0.04,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                            ),
                                                            Icon(
                                                              Icons
                                                                  .shopping_cart,
                                                              color:
                                                                  Colors.white,
                                                              size:
                                                                  screenWidth(
                                                                    context,
                                                                  ) *
                                                                  0.045,
                                                            ),
                                                            //Text("✅",style: TextStyle(fontSize: screenWidth(context)*0.04,color: Colors.white),)
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: Icon(
                                                    color: Color.fromARGB(
                                                      255,
                                                      255,
                                                      255,
                                                      255,
                                                    ),
                                                    Icons.add_shopping_cart,
                                                    size:
                                                        screenWidth(context) *
                                                        0.06,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                );
                                              },
                                            ),
                                            Consumer<Favorite>(
                                              builder: (context, favorite, child) {
                                                return ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        shape:
                                                            const CircleBorder(),
                                                        shadowColor:
                                                            Colors.transparent,
                                                        backgroundColor:
                                                            Colors.red,
                                                        padding: EdgeInsets.all(
                                                          screenWidth(context) *
                                                              0.02,
                                                        ),
                                                      ),
                                                  onPressed: () {
                                                    favorite.add(product);
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        duration: Duration(
                                                          seconds: 1,
                                                        ),
                                                        padding: EdgeInsets.all(
                                                          screenWidth(context) *
                                                              0.02,
                                                        ),

                                                        behavior:
                                                            SnackBarBehavior
                                                                .floating,

                                                        backgroundColor: Color(
                                                          0xFF006699,
                                                        ),
                                                        content: Row(
                                                          children: [
                                                            Text(
                                                              'Added successfully into Favorite ',
                                                              style: TextStyle(
                                                                fontSize:
                                                                    screenWidth(
                                                                      context,
                                                                    ) *
                                                                    0.04,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                            ),
                                                            Icon(
                                                              Icons.favorite,
                                                              color: Colors.red,
                                                              size:
                                                                  screenWidth(
                                                                    context,
                                                                  ) *
                                                                  0.045,
                                                            ),
                                                            //Text("✅",style: TextStyle(fontSize: screenWidth(context)*0.04,color: Colors.white),)
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: Icon(
                                                    color: Color.fromARGB(
                                                      255,
                                                      255,
                                                      255,
                                                      255,
                                                    ),
                                                    Icons.favorite,
                                                    size:
                                                        screenWidth(context) *
                                                        0.06,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      "\$${product.price}",
                                      style: const TextStyle(
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Colors.amber,
                                    ),
                                    Text(
                                      product.rate.toString(),
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
