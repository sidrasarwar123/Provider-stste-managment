import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_managment/provider/favourite_provider.dart';

class Myfavourite extends StatefulWidget {
  const Myfavourite({super.key});

  @override
  State<Myfavourite> createState() => _MyfavouriteState();
}

class _MyfavouriteState extends State<Myfavourite> {
  @override
  Widget build(BuildContext context) {
    final favouriteprovider = Provider.of<FavouriteProvider>(context);
     print("build");
    return Scaffold(
  
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Center(child: Text("Favourite")),
        actions: [
          InkWell(onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) =>  Myfavourite()));
          }, child:  Icon(Icons.favorite,color: Colors.white,)),
          SizedBox(width: 20,),
        ],
          ),
      
         body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: favouriteprovider.selectedItems.length,
              itemBuilder: (context, index) {
                return Consumer<FavouriteProvider>(builder: (context, value, child) {
                  return ListTile(
                    onTap: () {
                      if (value.selectedItems.contains(index)) {
                        value.removeItem(index);
                      } else {
                        value.addItem(index);
                      }
                     
                    },
                    title: Text("item " + index.toString()),
                    trailing: Icon(
                      value.selectedItems.contains(index)
                          ? Icons.favorite
                          : Icons.favorite_border_outlined,
                    ),
                  );
               
                });
              
              },
            ),
          ),
        ],
      ),
    );
  }
  
  }
  
 