import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_managment/provider/example_one_provider.dart';

class ExampleOnescreen extends StatefulWidget {
  const ExampleOnescreen({super.key});

  @override
  State<ExampleOnescreen> createState() => _ExampleOnescreenState();
}

class _ExampleOnescreenState extends State<ExampleOnescreen> {

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Center(child: Text("subscribe")),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer<ExampleOneProvider>(builder: (context, value, child) {
            return    Slider(
            min: 0,
            max: 1,
            value: value.value,
            onChanged: (val) {
              print(value.value);
              value.setValue(val);
              val = value.value;
        
            },
          );
          }),
           Consumer<ExampleOneProvider>(builder: (context, value, child) {
            return   Row(
            children: [
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(value.value),
                  ),
                  child: Center(child: Text("container 1")),
                ),
              ),
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(value.value),
                  ),
                  child: Center(child: Text("container 2")),
                ),
              ),
            ],
            );
          
                    }),
       
         
        ],
      ),
    );
  }
}
