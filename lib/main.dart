import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Fungsi pembuat kotak uji
  Container kotakUji(Color warna) {
    return Container(
      height: 75,
      width: 75,
      color: warna,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh Spacer - Step 3',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('Contoh Spacer - Step 3'),
          centerTitle: true,
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              kotakUji(Colors.amber),
              const Spacer(flex: 1), // jarak kecil antara amber & hijau
              SizedBox(
                width: 100,
                height: 100,
                child: kotakUji(Colors.green), // kotak hijau lebih besar
              ),
              const Spacer(flex: 2), // jarak lebih besar antara hijau & biru
              kotakUji(Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
