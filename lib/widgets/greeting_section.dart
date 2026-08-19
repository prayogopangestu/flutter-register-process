import 'package:flutter/material.dart';

import '../utils/colors.dart';

class GreetingSection extends StatelessWidget {
  const GreetingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hallo, firdaus 👋',
          style: TextStyle(
            fontSize: 30,
            height: 1.1,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
            color: kTitleText,
          ),
        ),
        SizedBox(height: 18),
        Text(
          'Kamu telah menyelesaikan pembayaran Uang Formulir, silahkan '
          'Lengkapi data dan ikuti Test/Observasi sesuai jadwal.',
          style: TextStyle(
            fontSize: 11,
            height: 1.55,
            color: kMutedText,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}