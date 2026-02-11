class CustomerModel {
  final String? id;
  final String name;
  final String phone;
  final double totalUdhar;

  CustomerModel({
    this.id,
    required this.name,
    required this.phone,
    this.totalUdhar = 0,
  });

  // Convert CustomerModel to map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'totalUdhar': totalUdhar,
    };
  }

  // Create CustomerModel from Firestore map
  factory CustomerModel.fromMap(Map<String, dynamic> map, String id) {
    return CustomerModel(
      id: id,
      name: map['name'] != null ? map['name'] as String : '',
      phone: map['phone'] != null ? map['phone'] as String : '',
      totalUdhar: map['totalUdhar'] != null
          ? (map['totalUdhar'] is int
          ? (map['totalUdhar'] as int).toDouble()
          : map['totalUdhar'] as double)
          : 0.0,
    );
  }
}
