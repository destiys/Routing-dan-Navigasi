import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  const SecondPage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            Image.network(
              imageUrl,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Produk
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Harga
                  Text(
                    "Rp $price",
                    style: const TextStyle(
                      fontSize: 20, 
                      color: Colors.green, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    child: Divider(), // Garis pemisah biar rapi
                  ),
                  
                  // Judul Tentang Produk
                  const Text(
                    "Tentang Produk",
                    style: TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Isi Deskripsi (Penjelasan Produk)
                  Text(
                    "Panthenol Acne Calming Water Gel Moisturizer dengan tekstur gel ringan dan unik, terasa seperti air dan memberikan sensasi cooling yang menenangkan kulit. Mengandung dan Ectoin, moisturizer ini efektif untuk membantu meredakan kemerahan dan menenangkan kulit berjerawat. Pemakaian rutin dapat membantu mengontrol minyak. Cocok digunakan untuk kulit acne prone dan berminyak. ",
                    style: TextStyle(
                      fontSize: 16, 
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),
                  
                  // Tombol Kembali
                  SizedBox(
                    width: double.infinity, // Tombol selebar layar
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Kembali"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}