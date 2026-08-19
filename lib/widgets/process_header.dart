import 'package:flutter/material.dart';

import '../utils/colors.dart';
import 'section_title.dart';

class ProcessHeader extends StatelessWidget {
  const ProcessHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: SectionTitle('Proses pendaftaran')),
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            border: Border.all(color: kBorderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.print_outlined,
            size: 18,
            color: Color(0xFF1A1D24),
          ),
        ),
      ],
    );
  }
}