import 'package:evently/ui/home/tabs/favorite_tab.dart';
import 'package:evently/ui/home/tabs/home_tab.dart';
import 'package:evently/ui/home/tabs/map_tab.dart';
import 'package:evently/ui/home/tabs/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  static const String routeName = '/home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;

  final List<Widget> pages = [HomeTab(), ProfileTab(), FavoriteTab(), MapTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [Expanded(child: pages[selectedIndex])]),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        onPressed: () {},
        shape: CircleBorder(
          side: BorderSide(color: Colors.white, width: 5),
        ),
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(Iconsax.home_outline),
              activeIcon: (Icon(Iconsax.home_bold)),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Iconsax.location_outline),
              activeIcon: Icon(Iconsax.location_bold),
              label: 'Map'),
          BottomNavigationBarItem(
              icon: Icon(Iconsax.heart_outline),
              activeIcon: Icon(Iconsax.heart_bold),
              label: 'Favorite'),
          BottomNavigationBarItem(
              icon: Icon(Iconsax.user_outline),
              activeIcon: Icon(Iconsax.user_bold),
              label: 'Profile'),
        ],
      ),
    );
  }
}
