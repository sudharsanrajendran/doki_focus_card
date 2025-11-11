import 'package:flutter/material.dart';
import '../../data/models/focus_state.dart';

class FocusViewModel extends ChangeNotifier {
  late FocusState state;

  FocusViewModel() {
    state = FocusState(
      mode: Mode.focus,
      duration: 60,
      scheduleOption: 'Next Free',
      muteChats: true,
      autoDecline: true,
      totalSessions: 0,
    );
  }

  void toggleMode(Mode mode) {
    state.mode = mode;
    notifyListeners();
  }

  void setDuration(int min) {
    state.duration = min;
    notifyListeners();
  }

  void setSchedule(String value) {
    state.scheduleOption = value;
    notifyListeners();
  }

  void toggleMute(bool val) {
    state.muteChats = val;
    notifyListeners();
  }

  void toggleAutoDecline(bool val) {
    state.autoDecline = val;
    notifyListeners();
  }

  void startSession() {
    state.totalSessions += 1;
    notifyListeners();
  }

  void resetState() {
    state = FocusState(
      mode: Mode.focus,
      duration: 60,
      scheduleOption: 'Next Free',
      muteChats: true,
      autoDecline: true,
      totalSessions: 0,
    );
    notifyListeners();
  }
}
