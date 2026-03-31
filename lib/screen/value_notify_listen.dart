import 'package:flutter/material.dart';

class ValueNotifyListen extends StatelessWidget {
  ValueNotifyListen({super.key});

  ValueNotifier<int> count = ValueNotifier<int>(0);
   ValueNotifier<bool> toggle = ValueNotifier<bool>(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Center(child: Text("subscribe")),
      ),
      body: Column(
        children: [
          ValueListenableBuilder(valueListenable: toggle, builder: (context, value, child) {
            return TextField(
            
              obscureText: toggle.value,
              decoration: InputDecoration(
                hintText: "Password",
                suffix: InkWell(
                  onTap: () {
                    toggle.value = !toggle.value;
                  },
                  child: Icon(value ?  Icons.visibility_off_outlined : Icons.visibility),),
              ),
            );
          }),
          
          Center(
            child: ValueListenableBuilder(
              valueListenable: count,
              builder: (context, value, child) {
                return Text(count.value.toString(), style: TextStyle(fontSize: 50));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          count.value++;
          print(count.value.toString());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
