import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimerProvider extends ChangeNotifier {

  int focusTime = 1500; // 25 min
  int shortTime = 300; // 5 min
  int longBreak = 900; // 15 min
  int interval = 3;

  late int _remainingTime;
  late int _totalTime;
  Timer? _timer;

  bool _isRunning = false;
  bool _isInitialized = false;

  String _phase = "Focus";
  int _completedIntervals = 0;

  TimerProvider() {
      loadData();
  }

  // ---------------- GETTERS ----------------

  String get phase => _phase;

  bool get isInitialized => _isInitialized;

  bool get isRunning => _isRunning;

  int get remainingTime => _remainingTime;

  double get progress {
    if (!_isInitialized) return 0;
    return 1 - (_remainingTime / _totalTime);
  }

  String get formattedTime {
    if (!_isInitialized) return "00:00";

    final minutes = (_remainingTime ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingTime % 60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }

  void startTimer() {
    if (_isRunning || !_isInitialized) return;
    _isRunning = true;
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (_remainingTime > 0) {
        _remainingTime--;
      } else {
        handlePhase();
      }
      saveData();
      notifyListeners();
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _isRunning = false;
    saveData();
    notifyListeners();
  }

  // toggleTimer
  void toggleTimer() {
    if (!_isInitialized) return;
    if (_isRunning) {
      stopTimer();
    } else {
      startTimer();
    }
  }

  // Phase Logic
  void handlePhase() {
    startTimer();
    if (_phase == "Focus") {
      _completedIntervals++;
      if (_completedIntervals % interval == 0) {
        setPhase("Long Break");
      } else {
        setPhase("Short Break");
      }
    } else {
      setPhase("Focus");
    }
    startTimer();
  }

  void setPhase(String phaseName) {
    _phase = phaseName;
    _isRunning = false;

    switch (phaseName) {
      case "Focus":
        _remainingTime = focusTime;
        _totalTime = focusTime;
        break;
      case "Short Break":
        _remainingTime = shortTime;
        _totalTime = shortTime;
        break;
      case "Long Break":
        _remainingTime = longBreak;
        _totalTime = longBreak;
        break;
    }

    saveData();
    notifyListeners();
  }

  // set focus time
  void setFocusTime(int seconds) {
    focusTime = seconds;
    if (_phase == "Focus") setPhase("Focus");
    saveData();
    notifyListeners();
  }

  // set short break time
  void setShortTime(int seconds) {
    shortTime = seconds;
    if (_phase == "Short Break") setPhase("Short Break");
    saveData();
    notifyListeners();
  }

  // set long break time
  void setLongBreak(int seconds) {
    longBreak = seconds;
    if (_phase == "Long Break") setPhase("Long Break");
    saveData();
    notifyListeners();
  }

  // set Interval
  void setIntervals(int count) {
    interval = count;
    saveData();
    notifyListeners();
  }

  // saveData logic
  void saveData() async {
    // Shared Preference
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("focusTime", focusTime);
    prefs.setInt("shortTime", shortTime);
    prefs.setInt("longBreak", longBreak);
    prefs.setInt("interval", interval);
    prefs.setString("phase", _phase);
    prefs.setInt("remainingTime", _remainingTime);
    prefs.setInt("totalTime", _totalTime);
  }

  // loadData logic
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    focusTime = prefs.getInt("focusTime") ?? 1500;
    shortTime = prefs.getInt("shortTime") ?? 300;
    longBreak = prefs.getInt("longBreak") ?? 900;
    interval = prefs.getInt("interval") ?? 4;

    _phase = prefs.getString("phase") ?? "Focus";
    _totalTime = prefs.getInt("totalTime") ?? focusTime;
    _remainingTime = prefs.getInt("remainingTime") ?? focusTime;

    _isInitialized = true;
    notifyListeners();
  }
}
