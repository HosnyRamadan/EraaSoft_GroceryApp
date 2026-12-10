import 'package:flutter/material.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
   
          Container(
          width: double.infinity,
          
            decoration:BoxDecoration(
            
              image:DecorationImage(image: Image.asset("assets/onbording.png").image
                                    , fit: BoxFit.cover) 
            ),
         
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Image.asset("assets/whitelogo.png"),
          SizedBox(height: 35.66),
               Text(
                "Welcome\n to our store",
                  
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 48,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 9),
                Text(
                "Ger your groceries in as fast as one hour",
                  
                  style: TextStyle(
                    color: Color(0xfffcfcfcb2),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
              //    maxLines: 2,
                //  overflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: 30.88),
                                      /* 7  Get Started Button  */
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.5),
                        child: 
                        InkWell(
                          onTap: () =>Navigator.pushReplacement( context,
        MaterialPageRoute(builder: (context) =>LoginScreen()),
                                ),
                          child: Container(
                              decoration: BoxDecoration(
                                  borderRadius:BorderRadius.circular(19),
                                  color: Color(0xff53B175),
                              
                              ),
                              width: 364,
                              height:67 ,
                              child: Center(child:  Text("Get Started",
                              style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight(600) ,
                              color: Color(0xffFFF9FF),
                            ))),
                          ),
                        ),
                      ),
                       SizedBox(height: 74,),
        ],
      ),
     ),
    );
  }
}
