import 'package:flutter/material.dart';
import 'package:qr_generater/features/home/view/home_page.dart';
import 'package:qr_generater/features/my_work/view/my_work_screen.dart';
import 'package:qr_generater/features/nav_bar/prisintation/view/navbar_page.dart';

abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String myWork = '/myWork';
  static const String navBar = '/navBar';
  // static const String user = '/user';
  // static const String reestPassword = '/rePass';
  // static const String home = '/home';
  // static const String profile = '/profile';
  // static const String settings = '/settings';
  // static const String navBar = '/navbar';
  // static const String listProduct = '/listProduct';
  // static const String infoProduct = '/infoProduct';
  // static const String cart = '/cart';
  // static const String favourites = '/favourites';

  static final Map<String, WidgetBuilder> routes = {
    myWork: (_) => const MyWorkScreen(),
    home: (_) => HomePage(),
    navBar: (_) => NavbarScreen(),
    // virfi: (_) => VirfiPage(),
    // reestPassword: (_) => RestPasswordPage(),
    // user: (_) => UsersPage(),
    // home: (_) => const HomePage(),
    // profile: (_) => ProfilePage(),
    // settings: (_) => const SettingsPage(),
    // navBar: (_) => NavbarScreen(),
    // listProduct: (_) => const ListProduct(),
    // infoProduct: (_) => const ProductInfoPage(),
    // cart: (_) => const CartPage(),
    // favourites: (_) => const FavouritePage(),
  };
}
