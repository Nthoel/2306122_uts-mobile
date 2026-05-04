import 'package:flutter/material.dart';

class QuestDetailPage extends StatelessWidget {
  final String title;
  final String place;
  final String description;
  final String image;
  final bool isTaken;
  final VoidCallback? onTakeQuest;
  final String rank;
  final String reward;

  const QuestDetailPage({
    super.key,
    required this.title,
    required this.place,
    required this.description,
    required this.image,
    required this.isTaken,
    this.onTakeQuest, // Tambahkan di constructor
    required this.rank,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Quest")),
      // Bungkus dengan SingleChildScrollView agar bisa discroll
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Lokasi: $place", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Text("Rank: $rank", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Text("Reward: $reward", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Text(description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Image.asset(image),

            const SizedBox(height: 30), // Jarak sebelum tombol
            // Tambahkan Tombol Take Quest
            SizedBox(
              width: double.infinity, // Tombol selebar layar
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isTaken
                      ? Colors.red
                      : Colors.blue, // Warna tombol
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (onTakeQuest != null) {
                    onTakeQuest!(); // Jalankan fungsi untuk mengubah ikon
                  }

                  // Tampilkan pesan
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isTaken
                            ? "Quest Dibatalkan"
                            : "Quest Berhasil Diambil!",
                      ),
                    ),
                  );

                  // Kembali ke halaman utama
                  Navigator.pop(context);
                },
                child: Text(
                  isTaken ? "Batalkan Quest" : "Ambil Quest",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
