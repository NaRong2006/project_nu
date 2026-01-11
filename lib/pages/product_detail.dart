import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:iconly/iconly.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/models/product.dart';
import 'package:project_nu/pages/cart_page.dart';
import 'package:project_nu/utils/app_text_style.dart';

class ProductDetail extends StatefulWidget {
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Detail"),
        actions: [
          Obx(() {
            return IconButton(
              onPressed: () {
                productController.addToFavorite(
                  Product(
                    id: widget.product.id,
                    name: widget.product.name,
                    category: widget.product.category,
                    price: widget.product.price,
                    image: widget.product.image,
                    description: widget.product.description,
                    rating: widget.product.rating,
                  ),
                );
              },
              icon: Icon(
                productController.isFavorite(widget.product.id)
                    ? IconlyBold.heart
                    : IconlyLight.heart,
                color: productController.isFavorite(widget.product.id)
                    ? Colors.red
                    : Colors.black,
              ),
            );
          }),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                widget.product.image,
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.product.name, style: AppTextStyle.h3),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "\$${widget.product.price}",
                      style: AppTextStyle.price,
                    ),
                    Text(
                      "\$${(widget.product.price * 0.8).toStringAsFixed(2)}",
                      style: AppTextStyle.oldPrice,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      widget.product.description,
                      style: AppTextStyle.bodyMedium,
                    ),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("${widget.product.rating}", style: AppTextStyle.h3),
                    Icon(IconlyBold.star, color: Colors.yellow.shade800),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  widget.product.category,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        productController.decrement();
                      },
                      icon: Icon(Icons.remove, color: Colors.white, size: 15),
                    ),
                  ),
                  SizedBox(width: 2),
                  Container(
                    width: 50,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black38,
                          offset: Offset(1, 4),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Obx(() {
                      return Text(productController.counter.toString());
                    }),
                  ),
                  SizedBox(width: 2),
                  Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        productController.increment();
                      },
                      icon: Icon(Icons.add, color: Colors.white, size: 15),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text("Price: ", style: AppTextStyle.bodyLarge),
                  Obx(() {
                    return Text(
                      "\$${productController.sumPrice(widget.product.price).toStringAsFixed(2)}",
                      style: AppTextStyle.price,
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  productController.addToCart(
                    Product(
                      id: widget.product.id,
                      name: widget.product.name,
                      category: widget.product.category,
                      price: widget.product.price,
                      image: widget.product.image,
                      description: widget.product.description,
                      rating: widget.product.rating,
                      quantity: productController.counter.value,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.blue,
                      content: Text(
                        "Added To Cart",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return CartPage();
                      },
                    ),
                  );
                },
                child: Text("Add to Cart", style: AppTextStyle.button),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
