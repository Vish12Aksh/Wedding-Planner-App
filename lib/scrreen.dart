import 'package:flutter/material.dart';
import 'package:wedding/VenueListing.dart';
import 'package:wedding/product/addprod.dart';
import 'package:wedding/WeddingWork.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;
  List<Widget> pages = [
    AddProd(),
    WeddingWork(),
    VenueListingPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.add_box),
          label: 'Add Product',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.checklist),
          label: 'Check List',
        ),
      ],type: BottomNavigationBarType.fixed, currentIndex: currentIndex,

      onTap: (index){
        setState(() {
          currentIndex = index;
        });
      },),
    );
  }
}
