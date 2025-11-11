import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/focus_state.dart';
import '../viewmodel/focus_viewmodel.dart';
import 'widgets/ai_suggestion.dart';
import 'widgets/duration_selector.dart';
import 'widgets/schedule_selector.dart';
import 'widgets/protection_toggles.dart';
import 'widgets/weekly_summary.dart';
import 'widgets/action_buttons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Consumer<FocusViewModel>(
                  builder: (context, vm, _) {
                    final state = vm.state;
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ToggleButtons(
                            isSelected: [
                              state.mode == Mode.focus,
                              state.mode == Mode.collaboration,
                            ],
                            onPressed: (index) {
                              vm.toggleMode(
                                index == 0 ? Mode.focus : Mode.collaboration,
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            children: const [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text('Focus'),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text('Collaboration'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const AiSuggestion(),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(child: DurationSelector()),
                              const SizedBox(width: 10),
                              Expanded(child: ScheduleSelector()),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ProtectionToggles(),
                          const SizedBox(height: 10),
                          const WeeklySummary(),
                          const SizedBox(height: 20),
                          ActionButtons(),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
