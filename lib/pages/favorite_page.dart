import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:iconly/iconly.dart';
import 'package:project_nu/controller/product_controller.dart';
import 'package:project_nu/pages/product_detail.dart';
import 'package:project_nu/utils/app_text_style.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite"),
        centerTitle: true,
      ),
      body: Obx(() {
        if(productController.favorite.isEmpty){
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(IconlyLight.heart, size: 50,),
                Text("Favorite Empty")
              ],
            ),
          );
        }else{
          return ListView.builder(
            // physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: productController.favorite.length,
            itemBuilder: (context, index) {
              final product = productController.favorite[index];
              final price = productController.favorite[index].price;
              final discount = price * 0.8;
              return InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetail(product: product),)),
                child: Stack(
                    children: [ Card(
                      child: Row(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(product.image, width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name, style: AppTextStyle.bodyLarge,),
                                Row(
                                  children: [
                                    Text(
                                      "\$${product.price.toStringAsFixed(2)}",
                                      style: AppTextStyle.price,),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text("\$${discount.toStringAsFixed(2)}",
                                      style: AppTextStyle.oldPrice,)
                                  ],
                                ),
                                Text(product.description,
                                  overflow: TextOverflow.ellipsis,),
                                Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 3),
                                      child: Text(product.category,
                                        style: TextStyle(color: Colors.white),),
                                    ),
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Text("${product.rating} ⭐")
                                  ],
                                )
                              ],
                            ),
                          )
                
                        ],
                      ),
                    ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Obx(() {
                          return IconButton(onPressed: () {
                            productController.removeFavorite(product);
                          },
                              icon: Icon(
                                productController.isFavorite(product.id)
                                    ? IconlyBold.heart
                                    : IconlyLight.heart,
                                color: productController.isFavorite(product.id)
                                    ? Colors.red
                                    : Colors.black,));
                        }),
                      )
                    ]),
              );
            },);
        }
      },),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {
          productController.clearFavorite();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.green.shade900,
              content: Text("Cleared Favorite")));
        },
        child: Icon(IconlyBold.delete,color: Colors.white,),
      ),
    );
  }
}
