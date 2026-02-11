import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/customerModel.dart';
import '../models/sales_model.dart';
import '../services/romate/firebase_services.dart';

enum Status { idle, loading, success, error }

class CustomerProvider extends ChangeNotifier {
  final FirebaseServices _service = FirebaseServices();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// -------------------
  /// AUTH
  /// -------------------
  User? _user;
  Status _authStatus = Status.idle;
  String? _authError;

  User? get user => _user;
  Status get authStatus => _authStatus;
  String? get authError => _authError;

  /// -------------------
  /// CUSTOMERS
  /// -------------------
  List<CustomerModel> _customers = [];
  Status _customerStatus = Status.idle;

  List<CustomerModel> get customers => _customers;
  Status get customerStatus => _customerStatus;

  /// -------------------
  /// SALES
  /// -------------------
  List<SaleModel> _sales = [];
  Status _salesStatus = Status.idle;

  List<SaleModel> get sales => _sales;

  /// -------------------
  /// TOTALS
  /// -------------------
  double get totalSales =>
      _sales.fold(0, (sum, item) => sum + item.price);

  double get cashSales =>
      _sales.where((e) => e.type == 'cash').fold(0, (sum, item) => sum + item.price);

  double get udhaarSales =>
      _sales.where((e) => e.type == 'udhaar').fold(0, (sum, item) => sum + item.price);

  double get onlineSales =>
      _sales.where((e) => e.type == 'online').fold(0, (sum, item) => sum + item.price);

  /// -------------------
  /// AUTH METHODS
  /// -------------------
  Future<void> signUp(String email, String password) async {
    try {
      _authStatus = Status.loading;
      notifyListeners();

      final userCredential =
      await _service.signUpWithEmail(email: email, password: password);

      _user = userCredential.user;
      _authStatus = Status.success;
    } catch (e) {
      _authStatus = Status.error;
      _authError = e.toString();
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    try {
      _authStatus = Status.loading;
      notifyListeners();

      final userCredential =
      await _service.loginWithEmail(email: email, password: password);

      _user = userCredential.user;
      _authStatus = Status.success;
    } catch (e) {
      _authStatus = Status.error;
      _authError = e.toString();
    }
    notifyListeners();
  }

  Future<void> logout() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }

  /// -------------------
  /// CUSTOMER METHODS
  /// -------------------
  void streamCustomers() {
    _customerStatus = Status.loading;
    notifyListeners();

    _service.streamCustomers().listen(
          (data) {
        _customers = data;
        _customerStatus = Status.success;
        notifyListeners();
      },
      onError: (_) {
        _customerStatus = Status.error;
        notifyListeners();
      },
    );
  }

  Future<void> addCustomer(CustomerModel customer) async {
    try {
      _customerStatus = Status.loading;
      notifyListeners();

      await _service.addCustomer(customer);
      streamCustomers();

      _customerStatus = Status.success;
    } catch (e) {
      _customerStatus = Status.error;
    }
    notifyListeners();
  }

  /// -------------------
  /// SALES METHODS
  /// -------------------
  Future<void> loadSales() async {
    try {
      _salesStatus = Status.loading;
      notifyListeners();

      final summary = await _service.getSalesSummary();
      // Convert summary into SaleModel list (optional) or just track totals
      _sales = []; // optionally leave empty if using totals directly

      _salesStatus = Status.success;
      notifyListeners();
    } catch (e) {
      _salesStatus = Status.error;
      notifyListeners();
    }
  }

  Future<void> addSale(SaleModel sale) async {
    try {
      _salesStatus = Status.loading;
      notifyListeners();

      await _service.addDailySales(sale);
      _sales.add(sale);

      _salesStatus = Status.success;
    } catch (e) {
      _salesStatus = Status.error;
    }
    notifyListeners();
  }

  Future<void> addUdhaarSale(String customerId, SaleModel sale) async {
    try {
      _salesStatus = Status.loading;
      notifyListeners();

      await _service.addUdhaar(customerId, sale);
      _sales.add(sale);

      _salesStatus = Status.success;
    } catch (e) {
      _salesStatus = Status.error;
    }
    notifyListeners();
  }

  Future<List<SaleModel>> getCustomerUdhaarSales(String customerId) async {
    try {
      _salesStatus = Status.loading;
      notifyListeners();

      final sales = await _service.getUdhaarSales(customerId);

      _salesStatus = Status.success;
      notifyListeners();

      return sales;
    } catch (e) {
      _salesStatus = Status.error;
      notifyListeners();
      return [];
    }
  }
}
