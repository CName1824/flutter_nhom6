import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }
  Widget myBody(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Text("Hello World!",
            style: TextStyle(color: Colors.red,fontSize:   30),
          )
        ),
        Icon(Icons.heart_broken, size: 100, color: Colors.red),
        Text("Lap trinh di dong",
          style: TextStyle(color: Colors.blue,fontSize:   30),
        ),
      ],
    );
  }  
}
