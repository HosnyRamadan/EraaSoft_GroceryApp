import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
    int counter = 0;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Counter Screen",
                      style: TextStyle(
                        color: Color(0xffF0F0F0),
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
             Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly ,
                  children: [
              
                     IconButton(onPressed: () {setState(() {counter++;  });},icon:Count(icon: Icons.add),),
                    
                    SizedBox(width: 9.75),
                    Text(
                      counter.toString(),
                      style: TextStyle(
                        color: Color(0xff181725),
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 9.75),
                   IconButton(onPressed: () {setState(() {counter--;  });},icon:Count(icon: Icons.remove),),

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
          color: icon == Icons.remove ? Color(0xffF36060) : Color(0xff53B175),
        ),
      ),
    );
  }
}
