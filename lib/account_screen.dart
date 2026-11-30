import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.only(left: 25, right: 25),
        child: Column(
          children: [
            PersonalInfo(),

            Divider(color: Color(0xffE2E2E2), thickness: 1),

            Menu(data: "Orders", icon: Icons.shopping_bag_outlined),
            Menu(data: "My Details", icon: Icons.badge_outlined),
            Menu(data: "Delivery Address", icon: Icons.location_on_outlined),
            Menu(data: "Payment Methods", icon: Icons.credit_card_outlined),
            Menu(data: "Notifications", icon: Icons.notifications_none),
            Menu(data: "Help", icon: Icons.help_outline),
            Menu(data: "About", icon: Icons.error_outline),
            SizedBox(height: 24.15),
            LogoutButton(),
            SizedBox(height: 24.15),
            B_N_Bar(),
          ],
        ),
      ),
    );
  }
}

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 20.99, bottom: 30),
      child: Row(
        children: [
          Image.asset("assets/id.png"),
          SizedBox(width: 20.16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Afsar Hossen",
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  //Spacer(),
                  SizedBox(width: 10.15),
                  Icon(Icons.edit, color: Color(0xff53B175), size: 15),
                ],
              ),
              Text(
                "Imshuvo97@gmail.com",
                style: TextStyle(
                  color: Color(0xff7C7C7C),
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Menu extends StatelessWidget {
  final String data;
  final IconData icon;

  const Menu({super.key, required this.data, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // SizedBox(height: 5,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: Color(0xff181725)),
                SizedBox(width: 10),
                Text(
                  data,
                  style: TextStyle(
                    color: Color(0xff181725),
                    fontSize: 18,
                    fontWeight: FontWeight(600),
                  ),
                ),
              ],
            ),
            Icon(Icons.chevron_right, color: Color(0xff181725)),
          ],
        ),

        SizedBox(height: 5),
        Divider(color: Color(0xffE2E2E2), thickness: 1),
      ],
    );
  }
}

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 364,
      height: 67,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        color: const Color(0xffF2F3F2),
      ),

      child: Stack(
        children: [

          // Logout Icon on the left
          const Positioned(
            left: 20,
            top: 0,
            bottom: 0,
            child: Icon(
              Icons.logout,
              color: Color(0xff53B175),
              size: 25,
            ),
          ),

          // Text in the center
          const Center(
            child: Text(
              "Log Out",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xff53B175),
              ),
            ),
          ),

        ],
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
        children: const [

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.storefront_outlined, size: 26),
              Text('Shop',
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.manage_search, size: 26),
              Text('Explore',
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined, size: 26),
              Text('Cart',
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 26),
              Text('Favourite',
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),),
            ],
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_outline, size: 26,color: Color(0xff53B175)),
              Text('Account',
                    style: TextStyle(
                      color: Color(0xff53B175),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),),
            ],
          ),

        ],
      ),
    );
  }
}


/* icons
Shop: Icons.storefront_outlined
Explore: Icons.manage_search
Cart: Icons.shopping_cart_outlined
Favourite: Icons.favorite_border
Account: Icons.person_outline
*/
