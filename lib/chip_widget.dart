import 'package:flutter/material.dart';

class ChipWidget extends StatelessWidget {
  final Color color; // parameter warna
  final String label; // opsional: label teks dinamis
  final double rating; // opsional: rating dinamis
  final IconData icon; // opsional: ikon dinamis

  const ChipWidget({
    super.key,
    this.color = Colors.brown, // default tetap coklat
    this.label = "Rating",
    this.rating = 5.0,
    this.icon = Icons.star,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: color), // pakai parameter
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 16), // pakai parameter ikon
          SizedBox(
            width: 8,
            height: 20,
            child: VerticalDivider(color: Colors.white),
          ),
          Text(
            "$label : $rating",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
