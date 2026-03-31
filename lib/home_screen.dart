import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {//stateless widget cannot change and cannot use setState to update the ui
   HomeScreen({super.key}); 
  int x = 10;   
  @override
  Widget build(BuildContext context) {
    print('HomeScreen built');
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.lightBlueAccent,
        title: Text("provider state managment"),
      ),
      body: 
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         Text(DateTime.now().toString()),  //every time the ui is built the date time will change
          Container(
            child: Center(child: Text(x.toString(),style: TextStyle(fontSize: 50),)),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        x++;
        print(x);
      
     
      },child: Icon(Icons.add),)
    );
  }
}