import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/registration_step_item.dart';

class RegistrationProcessState {
  const RegistrationProcessState({
    required this.steps,
    required this.activeStepIndex,
  });

  final List<RegistrationStepItem> steps;
  final int activeStepIndex;

  bool isActive(int index) => index <= activeStepIndex;

  RegistrationProcessState copyWith({int? activeStepIndex}) {
    return RegistrationProcessState(
      steps: steps,
      activeStepIndex: activeStepIndex ?? this.activeStepIndex,
    );
  }
}

class RegistrationProcessNotifier
    extends StateNotifier<RegistrationProcessState> {
  RegistrationProcessNotifier()
      : super(
          const RegistrationProcessState(
            activeStepIndex: 1,
            steps: [
              RegistrationStepItem('Pelaksanaan Observasi / Test Masuk'),
              RegistrationStepItem(
                'Proses Pembayaran Formulir dan Biaya Observasi',
              ),
              RegistrationStepItem('Pengumuman Hasil Observasi / Test Masuk'),
              RegistrationStepItem('Proses Daftar Ulang'),
              RegistrationStepItem('Proses Pembayaran Uang Pangkal'),
            ],
          ),
        );

  void selectStep(int index) {
    if (index < 0 || index >= state.steps.length) return;
    state = state.copyWith(activeStepIndex: index);
  }
}

final registrationProcessProvider = StateNotifierProvider<
    RegistrationProcessNotifier, RegistrationProcessState>(
  (ref) => RegistrationProcessNotifier(),
);