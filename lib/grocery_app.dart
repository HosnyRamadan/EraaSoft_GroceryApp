import 'splash_screen.dart';
import 'counter_screen.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'login_screen.dart';
import 'account_screen.dart';
import 'liquid_screen.dart';
import 'package:flutter/material.dart';
import 'checkout_screen.dart';
import 'order_screen.dart';
//import 'home_screen.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: LoginScreen(),
      // home: SignUPScreen(),
      //  home:HomeScreen(),
      //home: AccountScreen(),
     // home: CartScreen(),
      // home: SplashScreen(),
      //home: WelcomeScreen(),
      // home: HomeScreen(),
      // home: CounterScreen(),
      //home: LiquidScreen(),
      // home: CheckoutScreen(),
      home: OrderScreen(),
    );
  }
}
