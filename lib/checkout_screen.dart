import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      
        height: MediaQuery.of(context).size.height * 0.65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(17),topRight: Radius.circular(17)),
         color: Colors.white,
      border: Border.all(
      color: Color(0xffE2E2E2),
      width: 1,
    ),
        
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.2),
          child: Column(
            children: [
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Checkout",
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ), // TextStyle
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Icon(Icons.close), // Text
                ],
              ),
              SizedBox(height: 20),
              CheckoutMenu( data:"Delivery",action :"Select Method"),
              CheckoutMenu( data:"Pament",action :"Visa"),
              CheckoutMenu( data:"Promo Code",action :"Pick discount"),
              CheckoutMenu( data:"Total Cost",action :"\$13.97"),
                   /* 7 By placing an order you agree to our
                      Terms And Conditions */
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "By placing an order you agree to our",
                        style: TextStyle(fontSize: 12, color: Color(0xff7C7C7C)),
                      ),
                    ],
                  ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
        
                      Text(
                        "Terms ",
                        style: TextStyle(fontSize: 14,fontWeight:FontWeight(600), color: Color(0xff7C7C7C)),
                      ),
                      Text(
                        "And ",
                        style: TextStyle(fontSize: 14,fontWeight:FontWeight(600), color: Color(0xff181725)),
                      ),
                    Text(
                        "Conditions ",
                        style: TextStyle(fontSize: 14,fontWeight:FontWeight(600), color: Color(0xff7C7C7C)),
                      ),
                    ],
                  ),
        
           
                  SizedBox(height: 30),
                  /* 9  Place Order Button  */
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(19),
                      color: Color(0xff53B175),
                    ),
                    width:double.infinity,
                    height: 67,
                    child: Center(
                      child: Text(
                        "Place Order",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight(600),
                          color: Color(0xffFFF9FF),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
              
            ],
          ),
        ),
     
    );
  }
}

class CheckoutMenu extends StatelessWidget {
  final String data;
  final String action ;

  const CheckoutMenu({super.key, required this.data, required this.action});

  @override
  Widget build(BuildContext context) {
    return
    // SizedBox(height: 5,),
    Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
             data,
              style: TextStyle(
                color: Color(0xff7C7C7C),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ), // TextStyle
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        
            Spacer(),
        
            Text(
              action,
              style: TextStyle(
                color: Color(0xff181725),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ), // TextStyle
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(width: 15),
            Icon(Icons.chevron_right), // Text
          ],
        ),
        SizedBox(height: 15),
        Divider(),
        SizedBox(height: 15),
      ],
    );
  }
}
