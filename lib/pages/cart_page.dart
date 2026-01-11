import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:iconly/iconly.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/utils/app_text_style.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart Item"),
        centerTitle: true,
      ),
      body:Obx(() {
        if (productController.cartItem.isEmpty) {
         return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(IconlyBold.buy, size: 50,),
                Text("Cart Empty")
              ],
            ),
          );
        }else{
     return ListView.builder(
        shrinkWrap: true,
        itemCount: productController.cartItem.length,
        itemBuilder: (context, index) {
          final product = productController.cartItem[index];
          return SizedBox(
            height: 100,
            width: double.infinity,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    // LEFT SIDE: Image + Info
                    Expanded(
                      child: Row(
                        children: [
                          Image.asset(
                            product.image,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            width: 100,
                            height: 100,
                          ),
                          SizedBox(width: 8),
                          // Text Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  product.name,
                                  style: AppTextStyle.bodyMedium,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Obx(() {
                                  return Text(
                                    "\$${productController.priceCart(
                                        product.price, product.id)}",
                                    style: AppTextStyle.price,
                                  );
                                }),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    product.category,
                                    style: AppTextStyle.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 8),

                    // RIGHT SIDE: Buttons
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Minus button
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x14000000),
                                offset: Offset(1, 4),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              productController.decrementCart(
                                  productController.cartItem[index].id);
                            },
                            icon: Icon(Icons.remove, size: 16),
                          ),
                        ),
                        SizedBox(width: 10),
                        // Quantity
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Obx(() =>
                              Text(
                                productController.cartItem[index].quantity
                                    .toString(),
                                style: TextStyle(color: Colors.white),
                              )),
                        ),
                        SizedBox(width: 10),
                        // Plus button
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x14000000),
                                offset: Offset(1, 4),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              productController.incrementCart(
                                  productController.cartItem[index].id);
                              log(product.quantity.toString());
                            },
                            icon: Icon(Icons.add, size: 16),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },);}
      },),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Sub Total:"),
                Obx(() {
                  return Text("\$${productController.subTotal()}");
                })
              ],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery:"),
                Text("\$${productController.delivery().toStringAsFixed(2)}")
              ],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total:"),
                Obx(() {
                  return Text("\$${productController.total().toStringAsFixed(2)}");
                })
              ],
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {
          productController.clearCart();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.green.shade900,
              content: Text("Cleared Cart")));
      },
      child: Icon(IconlyBold.delete,color: Colors.white,),
      ),
    );
  }
}
