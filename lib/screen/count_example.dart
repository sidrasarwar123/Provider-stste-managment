import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_managment/provider/count_provider.dart';

class CountExample extends StatefulWidget {
  const CountExample({super.key});

  @override
  State<CountExample> createState() => _CountExampleState();
}

class _CountExampleState extends State<CountExample> {
   int count = 0;
  void initState() {
    super.initState();
     final countprovider=Provider.of<CountProvider>(context,listen: false);
    Timer.periodic(Duration(seconds: 2), (timer) {
    countprovider.setCount();
    });
  }

  @override
  Widget build(BuildContext context) {
     final countprovider=Provider.of<CountProvider>(context,listen: false);
 
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Center(child: Text("subscribe")),

      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center( //consumer widget ko rebuild khud hi decide karta hai ki uske child widget ko rebuild karna hai ya nahi
            child:  Consumer<CountProvider>(builder: (context,value ,child){
              
              return Text(value.count.toString(),style: TextStyle(fontSize: 50),);

            })
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
       countprovider.setCount();
          setState(() {});
        },
        child: Icon(Icons.add),)
    );
  }
}