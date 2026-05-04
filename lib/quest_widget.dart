import 'package:flutter/material.dart';
import 'package:aplikasi_pertemuan4/pages/detailquestpage.dart';

class QuestWidget extends StatelessWidget {
  final String title;
  final String place;
  final IconData icon;
  final Color backgroundColor;
  final Color iconBackgroundColor;
  final Color iconColor;
  final String description;
  final String image;
  final VoidCallback? onTakeQuest;
  final bool isTaken;
  final String rank;
  final String reward;

  const QuestWidget({
    super.key,
    this.title = 'Kiss the snake 10x',
    this.place = 'In Forest',
    this.icon = Icons.question_mark,
    this.backgroundColor = const Color.fromARGB(255, 251, 191, 169),
    this.iconBackgroundColor = Colors.yellowAccent,
    this.iconColor = Colors.black,
    this.description = 'Belum ada deskripsi',
    this.image = 'assets/images/bolang.jpg', // 🔥 default gambar
    this.onTakeQuest,
    this.isTaken = false,
    this.rank = 'C',
    this.reward = '100 XP',
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuestDetailPage(
              title: title,
              place: place,
              description: description, // 🔥 kirim data
              image: image, // 🔥 kirim gambar
              onTakeQuest: onTakeQuest,
              isTaken: isTaken,
              rank: rank,
              reward: reward,
            ),
          ),
        );
      },
      child: Ink(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 20),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const Padding(padding: EdgeInsets.all(8)),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBackgroundColor.withAlpha(100),
              ),
              child: Icon(icon, color: iconColor),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    place,
                    style: const TextStyle(color: Colors.black54, fontSize: 14),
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
