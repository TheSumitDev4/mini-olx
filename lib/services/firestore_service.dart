import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference _productsCollection =
      FirebaseFirestore.instance.collection('products');

  // Add a new product
  Future<void> addProduct(
      String name, double price, String description, String category, String uid) async {
    try {
      await _productsCollection.add({
        'name': name,
        'price': price,
        'description': description,
        'category': category,
        'uid': uid,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  // Get a stream of products (optionally filtered by category)
  Stream<QuerySnapshot> getProducts({String? category}) {
    Query query = _productsCollection.orderBy('createdAt', descending: true);
    
    if (category != null && category.isNotEmpty && category != 'All') {
      query = query.where('category', isEqualTo: category);
    }
    
    return query.snapshots();
  }

  // Delete a product
  Future<void> deleteProduct(String productId) async {
    try {
      await _productsCollection.doc(productId).delete();
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }
}
