import 'dart:ui';

import 'package:aplikasi_pertemuan4/chip_widget.dart';
import 'package:aplikasi_pertemuan4/header_widget.dart';
import 'package:aplikasi_pertemuan4/quest_widget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Petualangan Para Bocil',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            HeaderWidget(name: "Si Bolang", job: "Petualang", level: 500),
            Image.asset('assets/images/bolang.jpg'),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ChipWidget(
                  color: Colors.brown,
                  label: "price",
                  rating: 100000,
                  icon: Icons.attach_money,
                ),
                const SizedBox(width: 8.0),
                ChipWidget(
                  color: Colors.orange,
                  label: "rating",
                  rating: 5.0,
                  icon: Icons.star,
                ),
                const SizedBox(width: 8.0),
                ChipWidget(
                  color: Colors.green,
                  label: "stock",
                  rating: 10,
                  icon: Icons.local_offer,
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            const Text(
              'Si Bolang adalah karakter kartun yang terkenal di Indonesia. Dia adalah seorang anak laki-laki yang suka berpetualang dan memiliki banyak teman. Si Bolang sering muncul dalam berbagai cerita dan acara televisi anak-anak, mengajarkan nilai-nilai persahabatan, keberanian, dan kebaikan hati.',
            ),
            const SizedBox(height: 8.0),
            const Text(
              'Quest for unlock',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8.0),
            QuestWidget(
              title: 'Bermain petak umpet 10x',
              icon: Icons.circle_outlined,
              backgroundColor: Colors.green.shade100,
              iconBackgroundColor: Colors.green,
              iconColor: Colors.white,
            ),
            const SizedBox(height: 8.0),
            QuestWidget(
              title: 'Main layang-layang 5x',
              icon: Icons.circle_outlined,
              backgroundColor: Colors.red.shade100,
              iconBackgroundColor: Colors.red,
              iconColor: Colors.white,
            ),
            const SizedBox(height: 8.0),
            QuestWidget(
              title: 'Kumpulkan 50 Kerang Ajaib',
              icon: Icons.check_circle,
              backgroundColor: Colors.amber.shade100,
              iconBackgroundColor: Colors.orange,
              iconColor: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }
}
