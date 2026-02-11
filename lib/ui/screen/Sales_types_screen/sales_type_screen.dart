import 'package:flutter/material.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/config/widgets.dart';

class SalesTypeScreen extends StatefulWidget {
  const SalesTypeScreen({super.key});

  @override
  State<SalesTypeScreen> createState() => _SalesTypeScreenState();
}

class _SalesTypeScreenState extends State<SalesTypeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBar(
          title: Text(
            "Selected Sales Method",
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
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Widgets.elevatedButton(text: "Cash", color: Color(0xFFFF7070),height: 3,onPressed: (){Navigator.pushNamed(context, Routes.cashEntry);}),
            SizedBox(height: 30,),
            Widgets.elevatedButton(text: "Online", color: Color(0xFF70FF73),height: 3,onPressed: (){Navigator.pushNamed(context, Routes.onlineEntry);},),
            SizedBox(height: 30,),
            Widgets.elevatedButton(text: "Udhaar", height: 3,color: Color(0xFFFAFF70),onPressed: (){Navigator.pushNamed(context, Routes.udhaarEntry);},),
            SizedBox(height: 50,),
            SizedBox(
              width: 150, // ✅ fixed width
              child: ElevatedButton(
                onPressed: () {Navigator.pushReplacementNamed(context, Routes.dashboard);},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00008B),
                  padding: EdgeInsets.symmetric(vertical: 15), // horizontal padding is ignored since width is fixed
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center, // center icon + text inside fixed width
                  children: [
                    Icon(Icons.arrow_back,color: Colors.white,),
                    SizedBox(width: 5),
                    Text("Back",style: TextStyle(color: Colors.white),),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
