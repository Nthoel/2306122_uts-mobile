import 'package:flutter/material.dart';
import 'package:aplikasi_pertemuan4/chip_widget.dart';
import 'package:aplikasi_pertemuan4/header_widget.dart';
import 'package:aplikasi_pertemuan4/quest_widget.dart';
import 'package:aplikasi_pertemuan4/pages/loginpage.dart'; // Pastikan path ini sesuai struktur folder kamu

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 6',
      initialRoute: '/login',
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == '/home') {
          return MaterialPageRoute(builder: (context) => const HomePage());
        }
        return null;
      },
      routes: {
        '/login': (context) => Loginpage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // --- STATE DATA PROFIL ---
  String name = "Si Bolang";
  String job = "Petualang";
  String rank = "SSR";
  int level = 500;

  // --- STATE STATUS QUEST ---
  // Penanda apakah quest sudah diambil (true) atau belum (false)
  bool isQuest1Taken = false;
  bool isQuest2Taken = false;
  bool isQuest3Taken = true; // Default true sesuai gambar contoh kerang ajaib

  // Key untuk validasi form ubah data
  final _formKey = GlobalKey<FormState>();

  // Controller untuk membaca inputan teks
  final nameController = TextEditingController();
  final jobController = TextEditingController();
  final rankController = TextEditingController();
  final levelController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    jobController.dispose();
    rankController.dispose();
    levelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Petualangan Para Bocil',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- HEADER & GAMBAR ---
            HeaderWidget(name: name, job: job, level: level, rank: rank),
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

            // --- DAFTAR QUEST ---
            // Quest 1: Petak Umpet
            QuestWidget(
              title: 'Bermain petak umpet 10x',
              rank: 'B',
              reward: '200 XP, gold: 500',
              isTaken: isQuest1Taken, // Kirim status ke widget anak
              icon: isQuest1Taken ? Icons.check_circle : Icons.circle_outlined,
              backgroundColor: Colors.green.shade100,
              iconBackgroundColor: Colors.green,
              iconColor: const Color.fromARGB(255, 0, 0, 0),
              place: 'Di Taman',
              description: 'Main petak umpet sampai ketemu semua teman!',
              image: 'assets/images/petakumpet.jpg',
              onTakeQuest: () {
                setState(() {
                  // Toggle state: ubah true jadi false, false jadi true
                  isQuest1Taken = !isQuest1Taken;
                });
              },
            ),
            const SizedBox(height: 8.0),

            // Quest 2: Layang-layang
            QuestWidget(
              title: 'Main layang-layang 5x',
              rank: 'A',
              reward: '300 XP, gold: 1000',
              isTaken: isQuest2Taken,
              icon: isQuest2Taken ? Icons.check_circle : Icons.circle_outlined,
              backgroundColor: Colors.red.shade100,
              iconBackgroundColor: Colors.red,
              iconColor: const Color.fromARGB(255, 0, 0, 0),
              place: 'Di Lapangan',
              description: 'Terbangkan layangan setinggi 1000 meter!',
              image: 'assets/images/layanglayang.jpg',
              onTakeQuest: () {
                setState(() {
                  isQuest2Taken = !isQuest2Taken;
                });
              },
            ),
            const SizedBox(height: 8.0),

            // Quest 3: Kerang Ajaib
            QuestWidget(
              title: 'Kumpulkan 50 Kerang Ajaib',
              rank: 'S',
              reward: '500 XP, gold: 2000',
              isTaken: isQuest3Taken,
              icon: isQuest3Taken ? Icons.check_circle : Icons.circle_outlined,
              backgroundColor: Colors.amber.shade100,
              iconBackgroundColor: Colors.orange,
              iconColor: Colors.black87,
              place: 'Di Rock Bottom',
              description: 'Cari kerang langka yang bersinar di malam hari',
              image: 'assets/images/kerangajaib.jpg',
              onTakeQuest: () {
                setState(() {
                  isQuest3Taken = !isQuest3Taken;
                });
              },
            ),

            const SizedBox(height: 20),

            // --- FORM UBAH DATA ---
            const Text(
              "Ubah Data",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Form Nama
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Nama",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }
                      if (value.trim().length < 8) {
                        return 'Nama minimal terdiri dari 8 karakter';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Form Job
                  TextFormField(
                    controller: jobController,
                    decoration: const InputDecoration(
                      labelText: "Job",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Job tidak boleh kosong';
                      }
                      if (value.trim().length < 8) {
                        return 'Job minimal terdiri dari 8 karakter';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Form Rank
                  TextFormField(
                    controller: rankController,
                    decoration: const InputDecoration(
                      labelText: "Rank",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Rank tidak boleh kosong';
                      }
                      // Hanya huruf dan spasi
                      if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                        return 'Rank hanya boleh berisi huruf';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Form Level
                  TextFormField(
                    controller: levelController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Level",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Level tidak boleh kosong';
                      }
                      // Hanya angka bulat
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return 'Level hanya boleh diisi angka';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Tombol Ubah Data
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          name = nameController.text.trim();
                          job = jobController.text.trim();
                          rank = rankController.text.trim();
                          level = int.parse(levelController.text.trim());
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Data berhasil diubah!'),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );

                        // Opsional: Kosongkan textfield setelah disubmit
                        nameController.clear();
                        jobController.clear();
                        rankController.clear();
                        levelController.clear();
                      }
                    },
                    child: const Text("Ubah Data"),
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
