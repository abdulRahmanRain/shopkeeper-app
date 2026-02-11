import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/providers/providers.dart';
import 'package:shopkeeper/data/models/sales_model.dart';

class CashSales extends StatefulWidget {
  const CashSales({super.key});

  @override
  State<CashSales> createState() => _CashSalesState();
}

class _CashSalesState extends State<CashSales> {

  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  void _saveSale(CustomerProvider provider) {
    final productName = _productNameController.text.trim();
    final priceText = _priceController.text.trim();
    if (productName.isEmpty || priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter all fields")),
      );
      return;
    }

    final price = double.tryParse(priceText);
    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter a valid price")),
      );
      return;
    }

    // Create SaleModel
    final sale = SaleModel(
      productName: productName,
      price: price,
      type: "cash", // since this is CashSales
      date: DateTime.now(),
    );

    // Add sale via provider
    provider.addSale(sale);

    // Clear input fields
    _productNameController.clear();
    _priceController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Sale saved successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBar(
          title: Text(
            "Cash Sales Entry",
            style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: Colors.white
            ),
          ),
          centerTitle: true,
          backgroundColor: Color(0xFF00008B),
        ),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Widgets.textField(
                    controller: _productNameController,
                    hint: "Enter Product Name",
                    prefixIcon: Icons.production_quantity_limits
                ),
                SizedBox(height: 30),
                Widgets.textField(
                    controller: _priceController,
                    hint: "Enter Price",
                    prefixIcon: Icons.money
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: 150, // fixed width
                  child: ElevatedButton(
                    onPressed: () => _saveSale(provider),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF00008B),
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.plus_one, color: Colors.white),
                        SizedBox(width: 5),
                        Text("Save", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
