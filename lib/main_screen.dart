import 'package:flutter/material.dart';
// Impor file detail_screen.dart
import 'package:proyek_akhir_dicoding/detail_screen.dart'; 

// Ini adalah Kriteria 1 (StatelessWidget)
class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tempat Wisata'),
      ),
      // Kita pakai ListView.builder agar lebih efisien
      body: ListView.builder(
        itemCount: 1, // Nanti bisa diganti jika datanya banyak
        itemBuilder: (context, index) {
          // InkWell agar item bisa di-klik
          return InkWell(
            onTap: () {
              // Ini adalah Kriteria 3 (Navigasi)
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                // Pindah ke DetailScreen
                return DetailScreen(); 
              }));
            },
            child: Card(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  
                  // --- PENERAPAN LANGKAH 6 (RESPONSIF) ---
                  // 'Expanded' dengan 'flex: 1' untuk gambar.
                  // Gambar akan mengambil 1/3 dari lebar 'Row'.
                  Expanded(
                    flex: 1, 
                    child: Image.asset('images/Desa-Sembalun-Lombok-sumber-ig-sapanusantara.png'), // Jangan lupa tambahkan gambar
                  ),
                  
                  // --- PENERAPAN LANGKAH 6 (RESPONSIF) ---
                  // 'Expanded' dengan 'flex: 2' untuk teks.
                  // Teks akan mengambil 2/3 dari lebar 'Row'.
                  Expanded(
                    flex: 2, 
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Bukit Selong',
                            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          Text('Bukit Selong Desa Sembalun, Lombok Timur, Nusa Tenggara Barat.'),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}