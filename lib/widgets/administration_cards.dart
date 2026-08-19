import 'package:flutter/material.dart';

import '../utils/colors.dart';
import 'circle_icon.dart';

class AdministrationCards extends StatelessWidget {
  const AdministrationCards({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: AdministrationCard(
            icon: Icons.description_rounded,
            title: 'Berkas dokumen',
            description: 'Yuk, jangan lupa isi berkas pendaftaran',
            color: Color(0xFFFFD65A),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: AdministrationCard(
            icon: Icons.edit_document,
            title: 'Biodata peserta',
            description: 'Biodata lengkap, proses daftar jadi lebih tanggap',
            color: Color(0xFFFFD65A),
          ),
        ),
      ],
    );
  }
}

class AdministrationCard extends StatelessWidget {
  const AdministrationCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kBorderColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleIcon(
            icon: icon,
            backgroundColor: color,
            iconColor: kPrimaryBlue,
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: kTitleText,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              height: 1.35,
              color: kMutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}