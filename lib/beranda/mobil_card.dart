import 'package:flutter/material.dart';
import '../beranda/tombol_pesan.dart';

class MobilCard extends StatelessWidget {
  final String judul;
  final String harga;
  final String foto;

  const MobilCard({
    super.key,
    required this.judul,
    required this.harga,
    required this.foto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// FOTO
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Image.asset(
              foto,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// DETAIL
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  harga,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),

                /// TOMBOL PESAN
                TombolPesan(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
