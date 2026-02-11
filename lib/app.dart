
import 'package:flutter/material.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/ui/screen/OnlineEntry/online_sales.dart';
import 'package:shopkeeper/ui/screen/Sales_types_screen/sales_type_screen.dart';
import 'package:shopkeeper/ui/screen/Udhaar%20sales/udhaarsales.dart';
import 'package:shopkeeper/ui/screen/auth/login_screen.dart';
import 'package:shopkeeper/ui/screen/auth/sing_up_screen.dart';
import 'package:shopkeeper/ui/screen/cashEntry/cash_sales.dart';
import 'package:shopkeeper/ui/screen/customer.dart';
import 'package:shopkeeper/ui/screen/home/home_screen.dart';
import 'package:shopkeeper/ui/screen/splash_screen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      routes: {
        Routes.splash:(context)=>SplashScreen(),
        Routes.login:(context)=>LoginScreen(),
        Routes.singUp:(context)=>SignUpScreen(),
        Routes.dashboard:(context)=>HomeScreen(),
        Routes.salesTypesScreen:(context)=>SalesTypeScreen(),
        Routes.cashEntry:(context)=>CashSales(),
        Routes.onlineEntry:(context)=>OnlineSales(),
        Routes.udhaarEntry:(context)=>UdhaarSales(),
        Routes.addCustomer:(context)=>AddCustomer(),
      },
    );
  }
}
