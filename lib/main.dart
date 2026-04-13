import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  //inisialisasi data produk
  final String name = "SKINTIFIC 5% Panthenol Acne Calming Water Gel 45g";
  final int price = 106847;
  final String imageUrl = "https://tse1.mm.bing.net/th/id/OIP.-yC6znKhBIiKI_RmdIYF-gHaHa?pid=Api&P=0&h=180";
  final String description = "Deskripsi produk ";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => 
            HomePage(name: name, price: price, imageUrl: imageUrl, description: description,),
        '/second': (context) => SecondPage(
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
        ),
      },
    );
  }
}