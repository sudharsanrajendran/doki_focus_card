import 'package:flutter/material.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/utils/Constants/Const_Strings.dart';

class AiSuggestion extends StatelessWidget {
  const AiSuggestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.smart_toy_outlined,
                color: AppColors.accent,
              ),
              const SizedBox(width: 6),
              Text(
                ConstString.AI,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Text(
            ConstString.Aisummary,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
