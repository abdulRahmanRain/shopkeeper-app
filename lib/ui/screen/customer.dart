import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/models/customerModel.dart';
import 'package:shopkeeper/data/providers/providers.dart';

class AddCustomer extends StatefulWidget {
  const AddCustomer({super.key});

  @override
  State<AddCustomer> createState() => _AddCustomerState();
}

class _AddCustomerState extends State<AddCustomer> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  void _saveCustomer(CustomerProvider provider) async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();

    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter all fields")),
      );
      return;
    }

    final newCustomer = CustomerModel(
      id: null, // Firestore will generate ID
      name: name,
      phone: email,
      totalUdhar: 0.0,
    );

    try {
      await provider.addCustomer(newCustomer);

      _nameController.clear();
      _emailController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Customer added successfully")),
      );

      Navigator.pop(context); // go back to previous screen
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error adding customer: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AppBar(
          title: const Text(
            "Add Customer",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF00008B),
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
                    controller: _nameController,
                    hint: "Customer Name",
                    prefixIcon: Icons.person,
                  ),
                  const SizedBox(height: 20),
                  Widgets.textField(
                    controller: _emailController,
                    hint: "Customer Email",
                    prefixIcon: Icons.email,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _saveCustomer(provider),
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          "Save Customer",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00008B),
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
