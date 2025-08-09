import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz 1 - Yayan',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: QuizScreen(),
    );
  }
}

class QuizScreen extends StatelessWidget {
  // Data jawaban
  final List<String> jawaban = [
    "Dart adalah bahasa pemrograman, sedangkan Flutter adalah framework yang menggunakan Dart untuk membangun aplikasi lintas platform seperti Android, iOS, web, dan desktop.",
    "Flutter dikembangkan Google pada 2015 dengan nama “Sky” untuk Android, lalu rilis stabil sebagai Flutter 1.0 pada 2018, dan kini mendukung Android, iOS, web, serta desktop.",
    "Dalam Flutter, beberapa komponen layout yang sering digunakan antara lain Container untuk membungkus dan mengatur ukuran atau dekorasi widget, Row untuk menyusun widget secara horizontal, Column untuk menyusun secara vertikal, Stack untuk menumpuk widget, ListView untuk daftar yang bisa di-scroll, GridView untuk tampilan grid, Expanded untuk memperluas widget mengisi ruang kosong, Padding untuk memberi jarak di dalam widget, dan Align untuk mengatur posisi widget di dalam parent-nya.",
    "Dalam Flutter, elemen child pada List biasanya berupa widget individual yang akan ditampilkan, misalnya Text, Container, Image, Icon, atau widget lain yang ditempatkan di dalam ListView. Jika lebih dari satu, digunakan properti children (dalam bentuk list widget) seperti beberapa Text, Row, atau Card untuk membentuk item daftar.",
    "Desainer aplikasi mobile perlu memperhatikan konsistensi tampilan, kemudahan navigasi, responsivitas layar, kenyamanan warna dan teks, aksesibilitas, serta kesesuaian desain dengan tujuan aplikasi.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz 1 - Yayan Supriyatna'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Mata Kuliah: Mobile Programming TI21K1",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text("NIM: 2022.11.012"),
            Text("Nama: Yayan Supriyatna"),
            Text("Kelas: TI21K1"),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: jawaban.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(
                          "${index + 1}",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        jawaban[index],
                        style: TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
