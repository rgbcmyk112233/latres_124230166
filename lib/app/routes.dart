import 'package:flutter/material.dart';
import './app.dart';
import '../screens/favorite_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String favorites = '/favorites';
  static const String details = '/details';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      favorites: (context) => const FavoriteScreen(),
      // Detail screen akan dihandle dengan Navigator.push
    };
  }
}
