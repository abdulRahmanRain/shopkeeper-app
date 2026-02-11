class SaleModel {
  final String? id;
  final String productName;
  final double price;
  final String type; // cash, online, udhaar
  final String? customerId;
  final DateTime date;

  SaleModel({
    this.id,
    required this.productName,
    required this.price,
    required this.type,
    this.customerId,
    required this.date,
  });

  // Convert SaleModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'productName': productName,
      'price': price,
      'type': type,
      'customerId': customerId,
      'date': date.toIso8601String(), // store as string
    };
  }

  // Create SaleModel from Firestore Map
  factory SaleModel.fromMap(Map<String, dynamic> map, String saleId) {
    return SaleModel(
      id: saleId,
      productName: map['productName'] ?? '',
      price: map['price'] != null
          ? (map['price'] is int
          ? (map['price'] as int).toDouble()
          : map['price'] as double)
          : 0.0,
      type: map['type'] ?? 'cash',
      customerId: map['customerId'],
      date: map['date'] != null
          ? DateTime.tryParse(map['date']) ?? DateTime.now()
          : DateTime.now(),
    );
  }


}
