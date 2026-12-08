import 'package:eraa_soft_grocery_app/home_screen.dart';

import 'splash_screen.dart';
import 'package:flutter/material.dart';
//import 'home_screen.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'welcome_screen.dart';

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
      //home: CartScreen(),
      home: SplashScreen(),
      //home: WelcomeScreen(),
     // home: HomeScreen()
    );
  }
}
