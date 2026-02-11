import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/providers/providers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBar(
          title: Text(
            "Shop Daily",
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
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Total Sales: ${provider.totalSales}",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    child: Column(
                      children: [
                        Widgets.salesCard(
                            title: "Cash",
                            amount: provider.cashSales,
                            icon: Icons.monetization_on_sharp,
                            backgroundColor: Colors.green,
                            textColor: Colors.white,
                            iconColor: Colors.white
                        ),
                        SizedBox(height: 10),
                        Widgets.salesCard(
                            title: "Online",
                            amount: provider.onlineSales,
                            icon: Icons.payment,
                            backgroundColor: Colors.blueAccent,
                            textColor: Colors.white,
                            iconColor: Colors.white
                        ),
                        SizedBox(height: 10),
                        Widgets.salesCard(
                            title: "Udhaar",
                            amount: provider.udhaarSales,
                            icon: Icons.payments_outlined,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            iconColor: Colors.white
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  // 🔹 Elevated Button Added
                  Widgets.elevatedButton(text: "Add Sales",height: 2, onPressed: (){Navigator.pushNamed(context, Routes.salesTypesScreen);},)
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
