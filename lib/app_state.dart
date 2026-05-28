import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  String? profile;
  String zone = 'Food Court';
  bool nudgeLogged = false;
  List<int> challengeProgress = [0, 0, 0];
  int quizStep = 0;
  List<String> quizAnswers = [];
  bool showNotification = false;
  bool challengeBadge = true;

  void triggerNotification() {
    if (!showNotification) {
      showNotification = true;
      notifyListeners();
    }
  }

  void dismissNotification() {
    showNotification = false;
    notifyListeners();
  }

  void setZone(String z) {
    zone = z;
    showNotification = false;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 800), () {
      showNotification = true;
      notifyListeners();
    });
  }

  void setNudgeLogged(bool v) {
    nudgeLogged = v;
    notifyListeners();
  }

  void incrementChallenge(int index) {
    final limits = challengeLimits;
    if (index < challengeProgress.length && challengeProgress[index] < limits[index]) {
      challengeProgress[index]++;
      challengeBadge = false;
      notifyListeners();
    }
  }

  List<int> get challengeLimits {
    switch (profile) {
      case 'Competitor': return [1, 3, 1];
      case 'Empath': return [3, 1, 2];
      case 'Analyst': return [3, 1, 1];
      case 'Follower': return [1, 1, 3];
      default: return [1, 1, 1];
    }
  }

  bool get allChallengesDone {
    final limits = challengeLimits;
    for (int i = 0; i < 3; i++) {
      if (challengeProgress[i] < limits[i]) return false;
    }
    return true;
  }

  int get earnedXP {
    final xpValues = [30, 20, 10];
    final limits = challengeLimits;
    int total = 0;
    for (int i = 0; i < 3; i++) {
      if (challengeProgress[i] >= limits[i]) total += xpValues[i];
    }
    return total;
  }

  void addQuizAnswer(String answer) {
    quizAnswers.add(answer);
    quizStep++;
    notifyListeners();
  }

  void computeProfile() {
    final counts = <String, int>{'Competitor': 0, 'Empath': 0, 'Analyst': 0, 'Follower': 0};
    for (final a in quizAnswers) { counts[a] = (counts[a] ?? 0) + 1; }
    String best = 'Analyst';
    int bestCount = 0;
    counts.forEach((k, v) {
      if (v > bestCount) {
        bestCount = v;
        best = k;
      }
    });
    profile = best;
    notifyListeners();
  }

  void resetQuiz() {
    profile = null;
    quizStep = 0;
    quizAnswers = [];
    challengeProgress = [0, 0, 0];
    nudgeLogged = false;
    showNotification = false;
    challengeBadge = true;
    notifyListeners();
  }
}
