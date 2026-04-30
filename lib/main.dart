import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Fungsi generate data
  List<List<int>> generateData() {
    List<List<int>> data = List.generate(4, (index) => []);

    // Baris 1
    for (int i = 1; i <= 4; i++) {
      data[0].add(6 * i);
    }

    // Baris 2
    int ganjil = 3;
    for (int i = 0; i < 5; i++) {
      data[1].add(ganjil);
      ganjil += 2;
    }

    // Baris 3
    for (int i = 4; i < 10; i++) {
      data[2].add(i * i * i);
    }

    // Baris 4
    int nilai = 3;
    for (int i = 0; i < 7; i++) {
      data[3].add(nilai);
      nilai += 7;
    }

    return data;
  }

  // Fungsi FPB (Euclidean)
  int fpb(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  @override
  Widget build(BuildContext context) {
    var data = generateData();

    int a = 12;
    int b = 8;
    int hasilFPB = fpb(a, b);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Isi List & FPB")),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Isi List:", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              // Tampilkan data
              ...data.map((baris) => Text(baris.join(" "))),

              SizedBox(height: 20),

              // Tampilkan FPB
              Text("Bilangan 1: $a"),
              Text("Bilangan 2: $b"),
              Text("FPB $a dan $b = $hasilFPB"),
            ],
          ),
        ),
      ),
    );
  }
}