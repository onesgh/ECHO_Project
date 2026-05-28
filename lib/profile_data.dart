import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProfileData {
  final String emoji;
  final Color color;
  final Color lightColor;
  final String description;

  const ProfileData({
    required this.emoji,
    required this.color,
    required this.lightColor,
    required this.description,
  });
}

const Map<String, ProfileData> profileDataMap = {
  'Competitor': ProfileData(
    emoji: '🏆',
    color: AppColors.amber,
    lightColor: AppColors.lightAmber,
    description: 'You thrive on rankings. Echo keeps you ahead of the pack.',
  ),
  'Empath': ProfileData(
    emoji: '💚',
    color: AppColors.pink,
    lightColor: AppColors.lightPink,
    description: 'Impact on nature moves you. Echo shows how you\'re helping.',
  ),
  'Analyst': ProfileData(
    emoji: '🔍',
    color: AppColors.blue,
    lightColor: AppColors.lightBlue,
    description: 'Data over feelings. Echo gives you exact numbers.',
  ),
  'Follower': ProfileData(
    emoji: '👥',
    color: AppColors.purple,
    lightColor: AppColors.lightPurple,
    description: 'Social proof drives you. Echo shows what others are doing.',
  ),
};

String getNudgeMessage(String profile, String zone) {
  switch (profile) {
    case 'Competitor':
      switch (zone) {
        case 'Food Court': return 'Top 15% recycled today. Are you in?';
        case 'Ride Queue': return 'You\'re ranked #3 in ride-zone eco-score.';
        case 'Exit Plaza': return 'Leave in the top 20% today — you\'re close!';
        default: return 'Can you beat yesterday\'s eco-score?';
      }
    case 'Empath':
      switch (zone) {
        case 'Food Court': return 'Together we\'ve saved 12 kg of CO₂ this hour.';
        case 'Ride Queue': return 'Each choice here protects 3m² of forest.';
        case 'Exit Plaza': return 'Today you protected 2 m² of rainforest.';
        default: return 'Your choices ripple further than you know.';
      }
    case 'Analyst':
      switch (zone) {
        case 'Food Court': return 'You generated 340g less waste than average.';
        case 'Ride Queue': return 'Zone recycling rate: 73%. Park avg: 61%.';
        case 'Exit Plaza': return '1.42 kg CO₂ saved today. You\'re top 22%.';
        default: return 'Your eco-baseline: +1.42 kg CO₂ above avg.';
      }
    case 'Follower':
      switch (zone) {
        case 'Food Court': return '247 visitors chose the eco-tray today.';
        case 'Ride Queue': return 'Most guests here chose the green queue.';
        case 'Exit Plaza': return '89% chose eco-exit today. You in?';
        default: return 'Everyone\'s going green today. Join them?';
      }
    default:
      return 'Make a green choice today!';
  }
}

Map<String, dynamic> getChallenges(String profile) {
  switch (profile) {
    case 'Competitor':
      return {
        'color': AppColors.amber,
        'lightColor': AppColors.lightAmber,
        'challenges': [
          {'title': 'Top 20% today', 'desc': 'Rank in the top 20% of eco-scorers', 'total': 1, 'xp': 30},
          {'title': 'Recycling streak', 'desc': 'Hit the recycling bin before 3 others', 'total': 3, 'xp': 20},
          {'title': 'Beat your avg', 'desc': 'Save more CO₂ than your personal average', 'total': 1, 'xp': 10},
        ],
      };
    case 'Empath':
      return {
        'color': AppColors.pink,
        'lightColor': AppColors.lightPink,
        'challenges': [
          {'title': 'Save 3 sea creatures', 'desc': 'Skip single-use plastic at 3 food spots', 'total': 3, 'xp': 30},
          {'title': 'Plant a seed', 'desc': 'Choose the eco-meal option at least once', 'total': 1, 'xp': 20},
          {'title': 'Water guardian', 'desc': 'Use a refill station instead of buying water', 'total': 2, 'xp': 10},
        ],
      };
    case 'Analyst':
      return {
        'color': AppColors.blue,
        'lightColor': AppColors.lightBlue,
        'challenges': [
          {'title': 'Zone tracker', 'desc': 'Log your impact at 3 different park zones', 'total': 3, 'xp': 30},
          {'title': 'Below average waste', 'desc': 'Keep your waste 200g below visitor average', 'total': 1, 'xp': 20},
          {'title': 'Carbon audit', 'desc': 'Review your full CO₂ breakdown for today', 'total': 1, 'xp': 10},
        ],
      };
    case 'Follower':
      return {
        'color': AppColors.purple,
        'lightColor': AppColors.lightPurple,
        'challenges': [
          {'title': 'Join the majority', 'desc': 'Do what 78% of visitors do — choose the eco-tray', 'total': 1, 'xp': 30},
          {'title': 'Spread the word', 'desc': 'Share your eco-score with a friend', 'total': 1, 'xp': 20},
          {'title': 'Group effort', 'desc': 'Log 3 nudges at zones where others are active', 'total': 3, 'xp': 10},
        ],
      };
    default:
      return {'color': AppColors.green, 'lightColor': AppColors.lightGreen, 'challenges': []};
  }
}
