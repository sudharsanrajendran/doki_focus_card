enum Mode { focus, collaboration }

class FocusState {
  Mode mode;
  int duration;
  String scheduleOption;
  bool muteChats;
  bool autoDecline;
  int totalSessions;

  FocusState({
    required this.mode,
    required this.duration,
    required this.scheduleOption,
    required this.muteChats,
    required this.autoDecline,
    required this.totalSessions,
  });
}
