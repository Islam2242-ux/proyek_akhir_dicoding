// lib/detail_screen.dart
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView( // Ini untuk Kriteria 4 (Responsif, agar bisa di-scroll)
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Image.asset('images/Sembalun-Lombok_Mobile.png'),
              Container(
                margin: EdgeInsets.only(top: 16.0),
                child: Text(
                  'Bukit Selong',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Icon(Icons.calendar_today),
                        SizedBox(height: 8.0),
                        Text('Buka Setiap Hari'),
                      ],
                    ),
                    // Tambahkan info lain (jam buka, tiket, dll)
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Pemandangan yang indah ini adalah dari Bukit Selong, yang terletak di Desa Sembalun Lawang, Lombok Timur, Indonesia. Bukit Selong menawarkan panorama spektakuler dari petak-petak sawah dan perkebunan penduduk yang berwarna-warni di lembah Sembalun, dengan latar belakang pegunungan, termasuk Gunung Rinjani yang megah.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16.0),
                ),
              ),
              // Ini untuk Kriteria 2 (StatefulWidget)
              FavoriteButton(), // Kita buat widget terpisah
            ],
          ),
        ),
      ),
    );
  }
}

// Ini adalah Kriteria 2 (StatefulWidget)
class FavoriteButton extends StatefulWidget {
  @override
  _FavoriteButtonState createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
      ),
      onPressed: () {
        setState(() {
          isFavorite = !isFavorite;
        });
      },
    );
  }
}