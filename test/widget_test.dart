import 'package:flutter_test/flutter_test.dart';
import 'package:slicing_app/providers/registration_process_provider.dart';

void main() {
  test('registration process step selection updates global state', () {
    final notifier = RegistrationProcessNotifier();

    expect(notifier.state.steps.length, 5);
    expect(notifier.state.activeStepIndex, 1);
    expect(notifier.state.isActive(0), isTrue);
    expect(notifier.state.isActive(1), isTrue);
    expect(notifier.state.isActive(2), isFalse);

    notifier.selectStep(2);

    expect(notifier.state.activeStepIndex, 2);
    expect(notifier.state.isActive(0), isTrue);
    expect(notifier.state.isActive(1), isTrue);
    expect(notifier.state.isActive(2), isTrue);
    expect(notifier.state.isActive(3), isFalse);

    notifier.selectStep(1);

    expect(notifier.state.activeStepIndex, 1);
    expect(notifier.state.isActive(0), isTrue);
    expect(notifier.state.isActive(1), isTrue);
    expect(notifier.state.isActive(2), isFalse);
  });
}
