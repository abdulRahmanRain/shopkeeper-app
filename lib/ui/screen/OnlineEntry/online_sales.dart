import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/providers/providers.dart';
import 'package:shopkeeper/data/models/sales_model.dart';

class OnlineSales extends StatefulWidget {
  const OnlineSales({super.key});

  @override
  State<OnlineSales> createState() => _OnlineSalesState();
}

class _OnlineSalesState extends State<OnlineSales> {

  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  void _saveSale(CustomerProvider provider) {
    final productName = _productNameController.text.trim();
    final priceText = _priceController.text.trim();

    if (productName.isEmpty || priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter all fields")),
      );
      return;
    }

    final price = double.tryParse(priceText);
    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid price")),
      );
      return;
    }

    final sale = SaleModel(
      productName: productName,
      price: price,
      type: "online", // Online sales
      date: DateTime.now(),
    );

    provider.addSale(sale);

    _productNameController.clear();
    _priceController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Online sale saved successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Slightly different background
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AppBar(
          title: const Text(
            "Online Sales Entry",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF1E88E5), // Blue color for online sales
        ),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Widgets.textField(
                    controller: _productNameController,
                    hint: "Enter Product Name",
                    prefixIcon: Icons.production_quantity_limits,
                  ),
                  const SizedBox(height: 20),
                  Widgets.textField(
                    controller: _priceController,
                    hint: "Enter Price",
                    prefixIcon: Icons.money,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity, // full-width button
                    child: ElevatedButton.icon(
                      onPressed: () => _saveSale(provider),
                      icon: const Icon(Icons.cloud_upload, color: Colors.white),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          "Save Online Sale",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E88E5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
