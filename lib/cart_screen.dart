import 'package:flutter/material.dart';
import 'cart_data.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Text(
                "My Cart",
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 32.17),
            Divider(),
            //productItem(),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) => productItem(CartDataObject:cartallItems[index]),
                separatorBuilder: (context, index) =>
              Divider(indent: 25.2, endIndent: 25.2),
                itemCount: cartallItems.length,
              ),
            ),
            InkWell(
              onTap: () {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (context) => CheckoutScreen(),
    );
  },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(19),
                  color: Color(0xff53B175),
                ),
                width: 364,
                height: 67,
                child: Center(
                  child: Text(
                    "Go to checkout",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xffFFF9FF),
                    ),
                  ),
                ),
              ),
            ),
            B_N_Bar(),
          ],
        ),
      ),
    );
  }
}

/**
 class CartData {
  String fruitImage;
  String fruitName;
  String fruitQuantity;
  double fruitPrice;
  CartData(
     this.fruitImage,
     this.fruitName,
     this.fruitQuantity,
     this.fruitPrice,
  );
}

List<CartData> cartItems = [
  CartData('assets/pepper.png', 'Bell Pepper Red','1kg, Price', 4.99),
  CartData('assets/egg.png', 'Egg Chicken Red','4pcs, Price', 1.99),
  CartData('assets/banana.png', 'Organic Bananas','12kg, Price', 3.00),
  CartData('assets/ginger.png', 'Ginger','250gm, Price', 2.99),
];

 */
class productItem extends StatelessWidget {
  final CartData  CartDataObject ;
  const productItem({super.key,required this . CartDataObject});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
      child: Row(
        children: [
          Image.asset(CartDataObject.fruitImage),
          SizedBox(width: 32.7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                 CartDataObject.fruitName,
                  style: TextStyle(
                    color: Color(0xff181725),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                 CartDataObject.fruitQuantity,
                  style: TextStyle(
                    color: Color(0xff7C7C7C),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Count(icon: Icons.remove),
                    SizedBox(width: 9.75),
                    Text(
                      "1",
                      style: TextStyle(
                        color: Color(0xff181725),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 9.75),
                    Count(icon: Icons.add),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 83.67),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.close, color: Color(0xffB3B3B3)),
              SizedBox(height: 30),
              Text(
                "\$${CartDataObject.fruitPrice}",
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Count extends StatelessWidget {
  final IconData icon;

  const Count({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.67,
      width: 45.67,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Color(0xffF0F0F0)),
      ),
      child: Center(
        child: Icon(
          icon,
          color: icon == Icons.remove ? Color(0xffB3B3B3) : Color(0xff53B175),
        ),
      ),
    );
  }
}

class B_N_Bar extends StatelessWidget {
  const B_N_Bar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      color: Colors.white,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:  [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.storefront_outlined, size: 26),
              Text(
                'Shop',
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.manage_search, size: 26),
              Text(
                'Explore',
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
    Icon(Icons.shopping_cart_checkout, size: 26),
              Text(
                'Checkout',
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 26),
              Text(
                'Favourite',
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_outline, size: 26, color: Color(0xff53B175)),
              Text(
                'Account',
                style: TextStyle(
                  color: Color(0xff53B175),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
