import 'package:flutter/material.dart';
//import 'home_screen.dart';
import 'account_screen.dart';
import 'cart_screen.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    //home: LoginScreen(),
    // home: SignUPScreen(),
    //  home:HomeScreen(), CartScreen
    //home: AccountScreen(),
    home: CartScreen(),
    );
  }
}
