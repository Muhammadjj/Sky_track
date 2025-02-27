import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BottomBarItems {
  static List<BottomNavigationBarItem> get bottomNavItems =>
      const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Iconsax.home), label: ''),
        BottomNavigationBarItem(icon: Icon(Iconsax.activity), label: ''),
        BottomNavigationBarItem(icon: Icon(Iconsax.calendar), label: ''),
      ];
}
