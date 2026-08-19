import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/colors.dart';
import '../widgets/administration_cards.dart';
import '../widgets/greeting_section.dart';
import '../widgets/process_header.dart';
import '../widgets/registration_process_card.dart';
import '../widgets/schedule_card.dart';
import '../widgets/section_title.dart';

class PendaftarPage extends ConsumerWidget {
  const PendaftarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
          children: const [
            _HeaderBar(),
            SizedBox(height: 30),
            GreetingSection(),
            SizedBox(height: 18),
            ScheduleCard(),
            SizedBox(height: 30),
            SectionTitle('Lengkapi administrasi'),
            SizedBox(height: 14),
            AdministrationCards(),
            SizedBox(height: 30),
            ProcessHeader(),
            SizedBox(height: 12),
            RegistrationProcessCard(),
          ],
        ),
      ),
    );
  }
}

class _HeaderBar extends StatelessWidget {
  const _HeaderBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.close_rounded),
          visualDensity: VisualDensity.compact,
          tooltip: 'Tutup',
        ),
        const SizedBox(width: 4),
        const Text(
          'Pendaftar',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: kHeaderText,
          ),
        ),
      ],
    );
  }
}