import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 80,),
            Image(image: AssetImage("assets/order.png")),
            SizedBox(height: 66,),
             Text(
                  "Your Order has been",
                    
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                   maxLines: 1,
                 overflow: TextOverflow.ellipsis,
                  ),
                             Text(
                  "  accepted",
                    
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                   maxLines: 1,
                 overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 20,),
                             Text(
                  "Your items has been placcd and is on ",
                    
                    style: TextStyle(
                      color: Color(0xff7C7C7C),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                   maxLines: 1,
                 overflow: TextOverflow.ellipsis,
                  ),
                 Text(
                  "it’s way to being processed",
                    
                    style: TextStyle(
                      color: Color(0xff7C7C7C),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                   maxLines: 1,
                 overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 130,),
                 /* 9  Track Order Button  */
                    Padding(
                      padding: const EdgeInsetsGeometry.symmetric(horizontal: 24) ,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(19),
                          color: Color(0xff53B175),
                        ),
                        width:double.infinity,
                        height: 67,
                        child: Center(
                          child: Text(
                            "Track Order",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight(600),
                              color: Color(0xffFFF9FF),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24,),
                Text(
                    "Back to home",
                    
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                   maxLines: 1,
                 overflow: TextOverflow.ellipsis,
                  ),
                  
          ],
        ),
      ),
    );
  }
}
