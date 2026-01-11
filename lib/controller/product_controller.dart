import 'package:get_storage/get_storage.dart';
import 'package:get_x/get.dart';

import '../models/product.dart';

class ProductController extends GetxController {
  List<Product> products = [
    // ===== HOODIE =====
    Product(
      id: 'H001',
      name: 'Classic Green Hoodie',
      category: 'Hoodie',
      price: 45.0,
      image: 'assets/images/MH4750-1.png',
      description: 'Comfortable green hoodie, perfect for casual style.',
      quantity: 20,
      rating: 4.5,
    ),
    Product(
      id: 'H002',
      name: 'Oversize Black Hoodie',
      category: 'Hoodie',
      price: 55.0,
      image: 'assets/images/template-black-oversized-hoodie-unfolded-600nw-2489688971.png',
      description: 'Oversized black hoodie for streetwear lovers.',
      quantity: 15,
      rating: 4.2,
    ),
    Product(
      id: 'H003',
      name: 'Street Grey Hoodie',
      category: 'Hoodie',
      price: 48.0,
      image: 'assets/images/Boxy-Fit-Hoodie-streetwear-techwear.png',
      description: 'Stylish grey hoodie with a modern urban look.',
      quantity: 18,
      rating: 4.3,
    ),
    Product(
      id: 'H004',
      name: 'Minimal White Hoodie',
      category: 'Hoodie',
      price: 52.0,
      image: 'assets/images/minimalist-white-hoodie-mockup-soft-shadows-clean-high-quality-plain-perfect-showcasing-designs-branding-413238009.png',
      description: 'Minimalist white hoodie, soft cotton material.',
      quantity: 22,
      rating: 4.6,
    ),

    // ===== SHIRT =====
    Product(
      id: 'S001',
      name: 'Casual Denim Shirt',
      category: 'Shirt',
      price: 38.0,
      image: 'assets/images/bangladesh-tshirt-backside-design.png',
      description: 'Denim shirt with a classic cut for everyday wear.',
      quantity: 25,
      rating: 4.1,
    ),
    Product(
      id: 'S002',
      name: 'Formal White Shirt',
      category: 'Shirt',
      price: 42.0,
      image: 'assets/images/Formal-Straight-Point-Collar-White-Front-Mannequin-1.png',
      description: 'Elegant white shirt, perfect for office style.',
      quantity: 20,
      rating: 4.4,
    ),
    Product(
      id: 'S003',
      name: 'Checked Casual Shirt',
      category: 'Shirt',
      price: 36.0,
      image: 'assets/images/6300_041632_110_thom-browne-casual-hemd_001_p.1677072910.png',
      description: 'Comfortable checked shirt, casual and trendy.',
      quantity: 28,
      rating: 4.0,
    ),
    Product(
      id: 'S004',
      name: 'Slim Fit Polo Shirt',
      category: 'Shirt',
      price: 40.0,
      image: 'assets/images/PH4012-00-001_8000dKt8eliZVpMC_1200x1200.png',
      description: 'Slim fit polo shirt, soft cotton blend.',
      quantity: 30,
      rating: 4.3,
    ),

    // ===== SHOES =====
    Product(
      id: 'SH001',
      name: 'Running Sneakers',
      category: 'Shoes',
      price: 60.0,
      image: 'assets/images/4056b9935d82d9633bc1146ae25815cb55.png',
      description: 'Lightweight running sneakers for daily training.',
      quantity: 20,
      rating: 4.7,
    ),
    Product(
      id: 'SH002',
      name: 'Casual White Shoes',
      category: 'Shoes',
      price: 58.0,
      image: 'assets/images/6-na-ldf2522-6-layasa-white-original-imagz8tzbqxdcqwg.png',
      description: 'White casual shoes for a clean, modern look.',
      quantity: 18,
      rating: 4.2,
    ),
    Product(
      id: 'SH003',
      name: 'Leather Boots',
      category: 'Shoes',
      price: 80.0,
      image: 'assets/images/RTE3199_1_jpg.png',
      description: 'Premium leather boots for stylish outfits.',
      quantity: 12,
      rating: 4.8,
    ),
    Product(
      id: 'SH004',
      name: 'Sport Trainers',
      category: 'Shoes',
      price: 65.0,
      image: 'assets/images/pair-of-blue-running-sneakers-on-white-background-isolated.png',
      description: 'Sport trainers with excellent grip and comfort.',
      quantity: 22,
      rating: 4.5,
    ),

    // ===== BAG =====
    Product(
      id: 'B001',
      name: 'Red Sports Bag',
      category: 'Bag',
      price: 35.0,
      image: 'assets/images/b9ca7f8cb36776b95196fb741aee4f47114ce724_s--nGhXL61c--_fl_clip_pg_1_e_trim_c_fit_w_2000_h_3000_u_tcrttuyt8xafi2acibgb_fl_layer_apply_e_make_transparent.png',
      description: 'Bright red sports bag for gym and travel.',
      quantity: 18,
      rating: 4.3,
    ),
    Product(
      id: 'B002',
      name: 'Black Backpack',
      category: 'Bag',
      price: 40.0,
      image: 'assets/images/bad-everyday-backpack-bag-721864_1024x1024.png',
      description: 'Durable black backpack with multiple compartments.',
      quantity: 25,
      rating: 4.5,
    ),
    Product(
      id: 'B003',
      name: 'Canvas Tote Bag',
      category: 'Bag',
      price: 30.0,
      image: 'assets/images/totebags-2048px-3772.png',
      description: 'Eco-friendly tote bag for everyday use.',
      quantity: 28,
      rating: 4.1,
    ),

    // ===== ACCESSORIES =====
    Product(
      id: 'A001',
      name: 'Leather Watch',
      category: 'Accessories',
      price: 70.0,
      image: 'assets/images/FS6094_main_large.png',
      description: 'Classic leather watch, elegant and durable.',
      quantity: 15,
      rating: 4.9,
    ),
    Product(
      id: 'A002',
      name: 'Gold Bracelet',
      category: 'Accessories',
      price: 50.0,
      image: 'assets/images/armband-750-18-k-gelbgold-mit-diamant-0-38-ct-h-si-ey46479e15a01-171768310125.png',
      description: 'Minimalist gold bracelet for daily wear.',
      quantity: 20,
      rating: 4.4,
    ),

    // ===== JEANS =====
    Product(
      id: 'J001',
      name: 'Slim Fit Jeans',
      category: 'Jeans',
      price: 45.0,
      image: 'assets/images/hugo-boss-slim-fit-jeans-in-super-soft-blue-italian-denim-p17519-30577_image.png',
      description: 'Comfortable slim fit jeans for casual style.',
      quantity: 25,
      rating: 4.6,
    ),
    Product(
      id: 'J002',
      name: 'Classic Blue Jeans',
      category: 'Jeans',
      price: 42.0,
      image: 'assets/images/JeansClassicBlue_201902160001_4_1400x.png',
      description: 'Timeless classic blue jeans for everyday wear.',
      quantity: 30,
      rating: 4.5,
    ),
  ];
  RxList<Product> favorite = <Product>[].obs;
  RxList<Product> cartItem = <Product>[].obs;
  final GetStorage box = GetStorage();
  RxString search = ''.obs;
  RxList<Product> productsSearch = <Product>[].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadFavorite();
    loadCart();
    productsSearch.assignAll(products);
  }

  bool isFavorite(String id) {
    return favorite.any((element) => element.id == id);
  }

  void addToFavorite(Product product) {
    int index = favorite.indexWhere((element) => element.id == product.id);
    if (index == -1) {
      favorite.add(product);
    } else {
      favorite.removeAt(index);
    }
    saveFavorite();
  }
  void removeFavorite(Product product) {
    favorite.removeWhere((e) => e.id == product.id);
    saveFavorite();
  }
  void saveFavorite() {
    box.write('favorite',
        favorite.map((e) => e.toJson()).toList()
    );
  }
  void loadFavorite() {
    List? stored = box.read<List>('favorite');
    if(stored != null) {
      favorite.value = stored.map((e) => Product.fromJson(e)).toList();
    }
  }
  void clearFavorite() {
    favorite.clear();
    box.remove('favorite');
  }

  RxInt counter = 1.obs;
  void increment(){
    counter++;
  }
  void decrement() {
    if(counter == 1) return;
    counter--;
  }
  double sumPrice(double price){
      return counter.value * price;
  }

  void addToCart(Product product) {
    int index = cartItem.indexWhere((e) => e.id == product.id);
    if(index == -1) {
      cartItem.add(product);
      cartItem.refresh();
      saveCart();
    }else{
      cartItem[index].quantity += product.quantity;
      cartItem.refresh();
      saveCart();
    }
    counter.value = 1;
  }
  void incrementCart(String pid) {
    int index = cartItem.indexWhere((e) => e.id == pid);
    if(index != -1){
      cartItem[index].quantity+=1;
      cartItem.refresh();
      saveCart();
    }
  }
  void decrementCart(String pid) {
    int index = cartItem.indexWhere((e) => e.id == pid);
    if(index != -1){
      if (cartItem[index].quantity > 1) {
        cartItem[index].quantity-=1;
        cartItem.refresh();
        saveCart();
      }
    }
  }
  double priceCart(double price, String id) {
    int index = cartItem.indexWhere((e) => e.id == id);
    if (index >= 0) {
      return cartItem[index].quantity * cartItem[index].price;
    } else {
      return 0.00;
    }

  }

  double subTotal(){
    double total = 0;
    for(var price in cartItem){
      total += price.price * price.quantity;
    }
    return total;
  }
  double delivery(){
    return 1.49;
  }
  double total(){
    return subTotal() + delivery();
  }

  void saveCart(){
    box.write('carts', cartItem.map((e) => e.toJson()).toList());
  }
  void loadCart() {
    List? stored = box.read<List>('carts');
    if(stored != null) {
      cartItem.value = stored.map((e) => Product.fromJson(e)).toList();
    }
  }
  void clearCart() {
    cartItem.clear();
    box.remove('carts');
  }

  void searchProduct(String value) {
    search.value = value;
    if(search.isEmpty){
      productsSearch.assignAll(products);
    }else{
      productsSearch.assignAll(products.where((e) => e.name.toLowerCase().contains(value.toLowerCase())).toList());
    }
  }
  void filterByCategory(String category){
    if(category.isEmpty || category == 'All') {
      productsSearch.assignAll(products);
    }else{
      productsSearch.assignAll(products.where((e) => e.category == category).toList());
    }
  }
}
