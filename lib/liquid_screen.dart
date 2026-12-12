import 'package:flutter/material.dart';
import 'liquid_data.dart';

class LiquidScreen extends StatelessWidget {
  const LiquidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_back),
                  Text(
                    "Beverages",
                    style: TextStyle(
                      color: Color(0xff181725),
                      fontSize: 24,
                      fontWeight: FontWeight(600),
                    ),
                  ),
                  Icon(Icons.key),
                ],
              ),
              SizedBox(height: 10),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 174 / 249,
                  ),

                  itemCount: liquids.length,

                  itemBuilder: (context, index) {
                    // Get current object
                    LiquidData item = liquids[index];

                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),

                      child: Padding(
                        padding: EdgeInsets.all(15),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Image.asset(
                              item.image,
                              width: 110,
                              height: 62,
                              fit: BoxFit.contain,
                            ),

                            SizedBox(height: 33),

                            Text(item.name),

                            Text(item.description),

                            Spacer(),

                            Row(
                              children: [
                                Text(item.price),

                                Spacer(),

                                Container(
                                  height: 46,
                                  width: 46,
                                  decoration: BoxDecoration(
                                    color: Color(0xff53B175),
                                    borderRadius: BorderRadius.circular(17),
                                  ),
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
