import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:iconly/iconly.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/pages/cart_page.dart';
import 'package:project_nu/pages/favorite_page.dart';
import 'package:project_nu/pages/home_page.dart';
import 'package:project_nu/utils/app_text_style.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  ProductController productController = Get.put(ProductController());
  int selected = 0;
  List<Widget> pages = [
    HomePage(),
    FavoritePage(),
    CartPage(),
    Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          elevation: 1,
          indicatorColor: const Color(0xff111111).withOpacity(0.08),

          labelTextStyle: MaterialStateProperty.resolveWith<TextStyle>((
              states,) {
            if (states.contains(MaterialState.selected)) {
              return const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xff111111),
              );
            }
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            );
          }),

          iconTheme: MaterialStateProperty.resolveWith<IconThemeData>((states) {
            if (states.contains(MaterialState.selected)) {
              return const IconThemeData(color: Color(0xff111111), size: 24);
            }
            return const IconThemeData(color: Colors.grey, size: 22);
          }),
        ),
        child: NavigationBar(
          height: 72,
          selectedIndex: selected,
          onDestinationSelected: (index) {
            setState(() => selected = index);
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(IconlyLight.home),
              selectedIcon: Icon(IconlyBold.home),
              label: "Home",
            ),
            Stack(
              children: [
                const NavigationDestination(
                  icon: Icon(IconlyLight.heart),
                  selectedIcon: Icon(IconlyBold.heart),
                  label: "Favorite",
                ),
               Obx(() => (productController.favorite.isEmpty) ? SizedBox.shrink() :  Positioned(
                   right: 32,
                   top: -2,
                   child: Container(
                       padding: EdgeInsets.all(5),
                       decoration: const BoxDecoration(
                           color: Colors.red,
                           shape: BoxShape.circle
                       ),
                       child: Obx(() {
                         return Text(productController.favorite.length
                             .toString(), style: const TextStyle(color: Colors
                             .white),);
                       }))),)
              ],
            ),
            Stack(
              children: [
                const NavigationDestination(
                  icon: Icon(IconlyLight.buy),
                  selectedIcon: Icon(IconlyBold.buy),
                  label: "Cart",
                ),
                Obx(() => (productController.cartItem.isEmpty) ? SizedBox.shrink() :  Positioned(
                    right: 32,
                    top: -2,
                    child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle
                        ),
                        child: Obx(() {
                          return Text(productController.cartItem.length
                              .toString(), style: const TextStyle(color: Colors
                              .white),);
                        }))),)
              ],
            ),
            const NavigationDestination(
              icon: Icon(IconlyLight.profile),
              selectedIcon: Icon(IconlyBold.profile),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
