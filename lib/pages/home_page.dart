import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:iconly/iconly.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/models/product.dart';
import 'package:project_nu/pages/category_products_page.dart';
import 'package:project_nu/pages/product_detail.dart';
import 'package:project_nu/utils/app_text_style.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageController pageController = PageController();
  int indexPage = 0;
  // bool isFavorite = false;
  ProductController productController = Get.put(ProductController());
  TextEditingController searchController = TextEditingController();


  List<String> textCategories = [
    'All',
    'Hoodie',
    'Shirt',
    'Shoes',
    'Bag',
    'Accessories',
    'Jeans',
  ];
  List<String> imageCategories = [
    'assets/images/all.png',
    'assets/images/green-hoodie-with-hood-that-says-hoodie_1257035-4832.png',
    'assets/images/4154.png',
    'assets/images/hand-drawn-running-shoes-cartoon-illustration_23-2150903779.png',
    'assets/images/pngtree-a-watercolor-sports-bag-with-bright-black-and-red-colors-white-png-image_15721977.png',
    'assets/images/fashion-accessory-composition-with-isolated-image-luxury-female-goods-blank-background-vector-illustration_1284-65961.png',
    'assets/images/jeans-clip-art-illustration-vector.png',
  ];
  Timer? _timer;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer.periodic(Duration(seconds: 3), (timer) {
      if(indexPage < 2) {
        indexPage ++;
      }else{
        indexPage = 0;
      }
      pageController.animateToPage(indexPage, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _timer!.cancel();
    pageController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFCF8F8),

      // ================= APP BAR =================
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Location", style: AppTextStyle.bodySmall),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(IconlyBold.location, size: 18),
                  const SizedBox(width: 5),
                  const Text(
                    "Cambodia",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.black12.withOpacity(.06),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {},
                      icon: const Icon(IconlyBold.notification, size: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              // ================= SEARCH =================
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: TextField(
                        controller: searchController,
                        onChanged: (value) {
                          productController.searchProduct(value);
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: const Icon(IconlyLight.search),
                          hintText: "Search clothing",
                          hintStyle: AppTextStyle.bodyMedium,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(IconlyLight.filter, color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= PROMOTION SLIDER =================
              Container(
                height: 180,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF111111), Color(0xFF2C2C2C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: PageView(
                  controller: pageController,
                  scrollDirection: Axis.horizontal,
                  onPageChanged: (value) {
                    setState(() {
                      indexPage = value;
                    });
                  },
                  children: [
                    _buildPromotion(
                      title: "New Collection",
                      text1: "Discover",
                      text2: " 50% ",
                      text3: "for the first transaction",
                      btn: "Shop Now",
                      image:
                      "assets/images/1_750d1bfd-28c9-47af-bbe6-5e35f05bf331.png",
                    ),
                    _buildPromotion(
                      title: "Summer Sale",
                      text1: "Up to",
                      text2: " 70% ",
                      text3: "off selected items",
                      btn: "Explore",
                      image:
                      "assets/images/169233986803c85ff8c914e930002e3681d247079a.png",
                    ),
                    _buildPromotion(
                      title: "Exclusive",
                      text1: "Premium",
                      text2: " Styles ",
                      text3: "just for you",
                      btn: "View",
                      image:
                      "assets/images/-473Wx593H-701272763-maroon-MODEL.png",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              SmoothPageIndicator(
                controller: pageController,
                count: 3,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.black,
                  dotColor: Colors.grey,
                  dotHeight: 10,
                  dotWidth: 10,
                  spacing: 5,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Category", style: AppTextStyle.h3),
                  Text("See All", style: AppTextStyle.label),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  shrinkWrap: true,
                  // physics: NeverScrollableScrollPhysics(),
                  // padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                  itemCount: textCategories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) {
                         return CategoryProductsPage(category: textCategories[index]);
                        },));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 20),
                        child: Column(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: Colors.black12.withOpacity(.04),
                                shape: BoxShape.circle,
                              ),
                              child: Image.asset(
                                imageCategories[index],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Text(
                              textCategories[index],
                              style: AppTextStyle.bodySmall.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text("Popular", style: AppTextStyle.h3),
                  Spacer(),
                  Text("See All", style: AppTextStyle.label),
                ],
              ),
              Obx(() {
                if(productController.productsSearch.isEmpty){
                  return Center(child: Text("Product Not Found"),);
                }else{
                return   GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: productController.productsSearch.length,
                    itemBuilder: (context, index) {
                      double price = productController.productsSearch[index].price;
                      double discountedPrice = price * 0.8;
                      final product = productController.productsSearch[index];
                      return Stack(
                        children: [
                          InkWell(
                            child: Card(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      product.image,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style: AppTextStyle.bodyMedium,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  "\$${productController
                                                      .products[index].price}",
                                                  style: AppTextStyle.price,
                                                ),
                                                Text(
                                                  "\$${discountedPrice
                                                      .toStringAsFixed(2)}",
                                                  style: AppTextStyle.oldPrice,
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "${product
                                                  .rating.toStringAsFixed(2)}⭐",
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetail(product: product),));
                              productController.counter.value = 1;
                            },
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Obx(() {
                              return IconButton(
                                  onPressed: () {
                                    productController.addToFavorite(Product(
                                        id: product.id,
                                        name: product.name,
                                        category: product.category,
                                        price: price,
                                        image: product.image,
                                        description: product.description,
                                        rating: product.rating));
                                  },
                                  icon: Icon(
                                    productController.isFavorite(product.id)
                                        ? IconlyBold.heart
                                        : IconlyLight.heart,
                                    color: productController.isFavorite(product.id)
                                        ? Colors.red
                                        : Colors.black,)
                              );
                            }),
                          ),
                        ],
                      );
                    },
                  );
                }
              },)
            ],
          ),
        ),
      ),
    );
  }

  // ================= PROMOTION WIDGET =================
  Widget _buildPromotion({
    required String title,
    required String text1,
    required String text2,
    required String text3,
    required String btn,
    required String image,
  }) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.h3.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "$text1 ",
                        style: AppTextStyle.bodyMedium.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      TextSpan(
                        text: text2,
                        style: AppTextStyle.bodyMedium.copyWith(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                      TextSpan(
                        text: text3,
                        style: AppTextStyle.bodyMedium.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade900,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(btn, style: AppTextStyle.button),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Image.asset(
            image,
            width: 100,
            height: 140,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
