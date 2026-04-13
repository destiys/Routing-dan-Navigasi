import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  //
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  const HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Image.network(
            imageUrl,
            width: double.infinity,
            height: 500,
            fit: BoxFit.cover,
          ),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: .bold)),
          Text(price.toString(), style: TextStyle(fontSize: 20, color: Colors.green)),
          Text(description, style: TextStyle(fontSize: 16)),
          SizedBox(height: 20,),
          ElevatedButton(
            child: const Text('Lihat Detail'),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}