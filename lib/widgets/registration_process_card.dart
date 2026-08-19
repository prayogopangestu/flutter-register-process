import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/registration_process_provider.dart';
import '../utils/colors.dart';
import 'step_item.dart';

class RegistrationProcessCard extends ConsumerWidget {
  const RegistrationProcessCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final process = ref.watch(registrationProcessProvider);
    final notifier = ref.read(registrationProcessProvider.notifier);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kBorderColor),
      ),
      child: Column(
        children: [
          for (var index = 0; index < process.steps.length; index++)
            StepItem(
              key: ValueKey('process_step_$index'),
              step: process.steps[index],
              isActive: process.isActive(index),
              isLast: index == process.steps.length - 1,
              onTap: () => notifier.selectStep(index),
            ),
        ],
      ),
    );
  }
}