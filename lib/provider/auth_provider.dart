import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AuthProvider with ChangeNotifier {
  bool  isloading = false;
  bool get loading => isloading;
  setLoading(bool value){
    isloading = value;
    notifyListeners();
  }

  void login(String email, String password)async {
    setLoading(true);
    try {
      Response response = await post(Uri.parse("https://reqres.in/api/login"),
       body: {
        "email": email,
        "password": password
      });
      if(response.statusCode == 200){
        print("Login Success");
        setLoading(false);
      }else{
        print("Login Failed");
        setLoading(false);
      }
      
    } catch (e) {
      print(e.toString());
      
    }
   
  }

}