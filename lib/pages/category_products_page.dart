import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/pages/cart_page.dart';
import 'package:project_nu/pages/product_detail.dart';
import 'package:project_nu/utils/app_text_style.dart';

class CategoryProductsPage extends StatefulWidget {
  final String category;
  const CategoryProductsPage({super.key, required this.category});

  @override
  State<CategoryProductsPage> createState() => _CategoryProductsPageState();
}

class _CategoryProductsPageState extends State<CategoryProductsPage> {
  final ProductController productController = Get.find();
  @override
  Widget build(BuildContext context) {
    productController.filterByCategory(widget.category);
    return Scaffold(
      appBar: AppBar(title: Text(widget.category),),
      body: Obx(() {
        if (productController.productsSearch.isEmpty) {
          return const Center(child: Text('No products found'));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          itemCount: productController.productsSearch.length,
          itemBuilder: (context, index) {
            final product = productController.productsSearch[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetail(product: product),));
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Image.asset(product.image)),
                      Text(product.name,style: AppTextStyle.bodyLarge,),
                      Text(product.description,style: AppTextStyle.bodySmall,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("\$${(product.price * 0.7).toStringAsFixed(2)}",style: AppTextStyle.price,),
                                Text("\$${product.price}",style: AppTextStyle.oldPrice,),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(5)
                              ),
                              child: Text(product.category,style: AppTextStyle.bodyMedium.copyWith(color: Colors.white),))
                        ],
                      ),

                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
