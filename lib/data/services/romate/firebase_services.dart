import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shopkeeper/data/models/customerModel.dart';
import 'package:shopkeeper/data/models/sales_model.dart';

class FirebaseServices {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final String customerCollection = "customers";
  final String subcollection = "UdhaarSales";
  final String salesCollection = "Sales";

  /// ---------------------------
  /// Firebase Authentication
  /// ---------------------------

  // Signup with email and password
  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential =
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } catch (e) {
      throw Exception("Signup failed: $e");
    }
  }

  // Login with email and password
  Future<UserCredential> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential =
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// ---------------------------
  /// Customer Services
  /// ---------------------------

  // Add new customer
  Future<void> addCustomer(CustomerModel customer) async {
    final docRef = _db.collection(customerCollection).doc();
    final data = {'id': docRef.id, ...customer.toMap()};
    await docRef.set(data);
  }

  // Stream all customers
  Stream<List<CustomerModel>> streamCustomers() {
    return _db.collection(customerCollection).snapshots().map(
            (snapshot) => snapshot.docs
            .map((doc) => CustomerModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// ---------------------------
  /// Sales Services
  /// ---------------------------

  // Add daily sale (top-level)
  Future<void> addDailySales(SaleModel sale) async {
    final docRef = _db.collection(salesCollection).doc();
    final data = {'id': docRef.id, ...sale.toMap()};
    await docRef.set(data);
  }

  // Add Udhaar sale under a specific customer
  Future<void> addUdhaar(String customerId, SaleModel sale) async {
    final docRef =
    _db.collection(customerCollection).doc(customerId).collection(subcollection).doc();
    final data = {'id': docRef.id, ...sale.toMap()};
    await docRef.set(data);
  }

  // Get Udhaar sales of a specific customer
  Future<List<SaleModel>> getUdhaarSales(String customerId) async {
    final snapshot = await _db
        .collection(customerCollection)
        .doc(customerId)
        .collection(subcollection)
        .get();

    return snapshot.docs
        .map((doc) => SaleModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  /// ---------------------------
  /// Sales Summary (Total, Cash, Online, Udhaar)
  /// ---------------------------
  Future<Map<String, double>> getSalesSummary() async {
    double totalSales = 0;
    double cashSales = 0;
    double udhaarSales = 0;
    double onlineSales = 0;

    // 1️⃣ Top-level sales
    final salesSnapshot = await _db.collection(salesCollection).get();
    for (var doc in salesSnapshot.docs) {
      final data = doc.data();
      final price = (data['price'] ?? 0).toDouble();
      final type = data['type'] ?? 'cash';

      totalSales += price;
      if (type == 'cash') cashSales += price;
      if (type == 'udhaar') udhaarSales += price;
      if (type == 'online') onlineSales += price;
    }

    // 2️⃣ Udhaar sales under each customer
    final customerSnapshot = await _db.collection(customerCollection).get();
    for (var customerDoc in customerSnapshot.docs) {
      final udhaarSnapshot = await _db
          .collection(customerCollection)
          .doc(customerDoc.id)
          .collection(subcollection)
          .get();

      for (var udhaarDoc in udhaarSnapshot.docs) {
        final data = udhaarDoc.data();
        final price = (data['price'] ?? 0).toDouble();
        final type = data['type'] ?? 'udhaar';

        totalSales += price;
        if (type == 'cash') cashSales += price;
        if (type == 'udhaar') udhaarSales += price;
        if (type == 'online') onlineSales += price;
      }
    }

    return {
      "totalSales": totalSales,
      "cashSales": cashSales,
      "udhaarSales": udhaarSales,
      "onlineSales": onlineSales,
    };
  }
}
