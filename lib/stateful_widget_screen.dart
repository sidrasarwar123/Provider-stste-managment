import 'package:flutter/material.dart';

class StatefulWidgetScreen extends StatefulWidget {
  const StatefulWidgetScreen({super.key});//stateful widget can change and use setState to update the ui

  @override
  State<StatefulWidgetScreen> createState() => _StatefulWidgetScreenState();
}

class _StatefulWidgetScreenState extends State<StatefulWidgetScreen> {
  int count=0;
  @override
  Widget build(BuildContext context) {
    print('StatefulWidgetScreen built');
    return Scaffold(
        appBar: AppBar(backgroundColor: Colors.lightBlueAccent,
        title: Text("provider state managment"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Container(
            child: Center(child: Text(count.toString(),style: TextStyle(fontSize: 50),)),
          )

        ],
      ),
        floatingActionButton: FloatingActionButton(onPressed: (){
        count++;
        print(count);
        setState(() {
          
        });
     
      },child: Icon(Icons.add),)
    );
  }
}