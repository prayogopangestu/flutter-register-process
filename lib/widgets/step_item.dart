import 'package:flutter/material.dart';

import '../models/registration_step_item.dart';
import '../utils/colors.dart';

class StepItem extends StatelessWidget {
  const StepItem({
    super.key,
    required this.step,
    required this.isActive,
    required this.isLast,
    required this.onTap,
  });

  final RegistrationStepItem step;
  final bool isActive;
  final bool isLast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dotColor = isActive ? kPrimaryBlue : const Color(0xFFE6E7EB);
    final textColor =
        isActive ? const Color(0xFF1D2130) : const Color(0xFFC0C4CC);
    final fontWeight = isActive ? FontWeight.w900 : FontWeight.w600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: isActive ? 64 : 48,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 20,
              child: Column(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: isActive ? kSoftBlue : const Color(0xFFF1F2F4),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Container(
                      width: isActive ? 11 : 10,
                      height: isActive ? 11 : 10,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        border: isActive
                            ? Border.all(color: Colors.white, width: 1.8)
                            : null,
                      ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        color: isActive
                            ? kPrimaryBlue.withOpacity(0.25)
                            : const Color(0xFFF0F1F3),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 1, bottom: 14),
                child: Text(
                  step.title,
                  style: TextStyle(
                    fontSize: isActive ? 12.2 : 11.2,
                    height: 1.35,
                    fontWeight: fontWeight,
                    color: textColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}