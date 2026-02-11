import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/providers/providers.dart';
import 'package:shopkeeper/data/models/sales_model.dart';
import 'package:shopkeeper/data/models/customerModel.dart';

class UdhaarSales extends StatefulWidget {
  const UdhaarSales({super.key});

  @override
  State<UdhaarSales> createState() => _UdhaarSalesState();
}

class _UdhaarSalesState extends State<UdhaarSales> {
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  CustomerModel? _selectedCustomer;

  void _saveSale(CustomerProvider provider) {
    final productName = _productNameController.text.trim();
    final priceText = _priceController.text.trim();

    if (_selectedCustomer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a customer")),
      );
      return;
    }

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
      type: "udhaar",
      customerId: _selectedCustomer!.id,
      date: DateTime.now(),
    );

    provider.addUdhaarSale(_selectedCustomer!.id!, sale);

    _productNameController.clear();
    _priceController.clear();
    setState(() => _selectedCustomer = null);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Udhaar sale saved successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AppBar(
          title: const Text(
            "Udhaar Sales Entry",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFFFFA000), // orange for Udhaar
        ),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          final customers = provider.customers;

          // If no customers exist
          if (customers.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.person_off, size: 60, color: Colors.grey),
                    const SizedBox(height: 20),
                    const Text(
                      "No customers found.\nPlease create a customer first to add Udhaar sales.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black54),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to your Add Customer screen
                        Navigator.pushNamed(context, Routes.addCustomer);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFA000),
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Add Customer",
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          // Otherwise show the normal Udhaar form
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Customer Dropdown
                  DropdownButtonFormField<CustomerModel>(
                    value: _selectedCustomer,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                      hintText: "Select Customer",
                    ),
                    items: customers.map((customer) {
                      return DropdownMenuItem(
                        value: customer,
                        child: Text(customer.name),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedCustomer = val;
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  // Product Name
                  Widgets.textField(
                    controller: _productNameController,
                    hint: "Enter Product Name",
                    prefixIcon: Icons.production_quantity_limits,
                  ),
                  const SizedBox(height: 20),

                  // Price
                  Widgets.textField(
                    controller: _priceController,
                    hint: "Enter Price",
                    prefixIcon: Icons.money,
                  ),
                  const SizedBox(height: 40),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _saveSale(provider),
                      icon: const Icon(Icons.credit_card, color: Colors.white),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          "Save Udhaar Sale",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFA000),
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
