import 'package:hive_flutter/hive_flutter.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../models/favorite.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HiveService {
  static late Box<Product> _productBox;
  static late Box<CartItem> _cartBox;
  static late Box<Favorite> _favoritesBox;

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(ProductAdapter());
    Hive.registerAdapter(CartItemAdapter());
    Hive.registerAdapter(FavoriteAdapter());

    _productBox = await Hive.openBox<Product>('products');
    _cartBox = await Hive.openBox<CartItem>('cart');
    _favoritesBox = await Hive.openBox<Favorite>('favorites');
  }

  // Produits
  static List<Product> getAllProducts() => _productBox.values.toList();

  static void addProduct(Product p) {
    _productBox.put(p.id, p);
    FirebaseService.addProduct(p);
  }

  static void deleteProduct(String id) {
    final product = _productBox.get(id);
    _productBox.delete(id);

    // Remove from favorites if it exists
    final favorites = _favoritesBox.values.toList();
    for (int i = favorites.length - 1; i >= 0; i--) {
      if (favorites[i].productId == id) {
        _favoritesBox.deleteAt(i);
      }
    }

    // Remove from cart if it exists
    final cartItems = _cartBox.values.toList();
    for (int i = cartItems.length - 1; i >= 0; i--) {
      if (cartItems[i].productId == id) {
        _cartBox.deleteAt(i);
      }
    }

    // Delete from Firebase
    FirebaseService.deleteProduct(id);
  }

  static Product? getProductById(String id) => _productBox.get(id);

  // Panier
  static List<CartItem> getCartItems() => _cartBox.values.toList();

  static void addToCart(Product p) {
    final index = _cartBox.values.toList().indexWhere((e) => e.productId == p.id);
    if (index == -1) {
      _cartBox.add(CartItem(productId: p.id, quantity: 1));
    } else {
      final item = _cartBox.getAt(index)!;
      _cartBox.putAt(index, CartItem(productId: item.productId, quantity: item.quantity + 1));
    }
  }

  static void decrementCart(int index) {
    final item = _cartBox.getAt(index)!;
    if (item.quantity > 1) {
      _cartBox.putAt(index, CartItem(productId: item.productId, quantity: item.quantity - 1));
    } else {
      _cartBox.deleteAt(index);
    }
  }

  static void removeFromCart(int index) => _cartBox.deleteAt(index);

  static void clearCart() => _cartBox.clear();

  // Favoris
  static List<String> getFavoritesIds() => _favoritesBox.values.map((f) => f.productId).toList();

  static bool isFavorite(String id) => getFavoritesIds().contains(id);

  static void toggleFavorite(String id) {
    final index = _favoritesBox.values.toList().indexWhere((f) => f.productId == id);
    if (index == -1) {
      _favoritesBox.add(Favorite(id));
    } else {
      _favoritesBox.deleteAt(index);
    }
  }

  // Clean up invalid favorites (products that no longer exist)
  static void cleanInvalidFavorites() {
    final invalidIndices = <int>[];

    for (int i = 0; i < _favoritesBox.length; i++) {
      final favorite = _favoritesBox.getAt(i);
      if (favorite != null) {
        final product = getProductById(favorite.productId);
        if (product == null) {
          invalidIndices.add(i);
        }
      }
    }

    // Delete in reverse order to maintain correct indices
    for (int i = invalidIndices.length - 1; i >= 0; i--) {
      _favoritesBox.deleteAt(invalidIndices[i]);
    }
  }
}

class FirebaseService {
  static final CollectionReference productsRef =
  FirebaseFirestore.instance.collection('products');

  static Future<void> addProduct(Product p) async {
    await productsRef.doc(p.id).set(p.toMap());
  }

  static Future<void> deleteProduct(String id) async {
    await productsRef.doc(id).delete();
  }

  static Future<List<Product>> getAllProducts() async {
    final snapshot = await productsRef.get();
    return snapshot.docs
        .map((doc) => Product.fromMap(doc.id, doc.data() as Map<String, dynamic>))
        .toList();
  }

  static Future<void> syncProductsFromFirebase() async {
    final products = await getAllProducts();
    for (var product in products) {
      HiveService._productBox.put(product.id, product);
    }
  }
}