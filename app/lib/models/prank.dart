import 'package:flutter/material.dart';

class Prank {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String emoji;
  final String category;
  final String language;
  final int durationSeconds;
  final double rating;
  final int reviewsCount;
  final int playsCount;
  final String audioAsset;
  final bool isTrending;
  final int ageRating;
  final List<Color> gradientColors;

  const Prank({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.emoji,
    required this.category,
    required this.language,
    required this.durationSeconds,
    required this.rating,
    required this.reviewsCount,
    required this.playsCount,
    required this.audioAsset,
    required this.isTrending,
    required this.ageRating,
    required this.gradientColors,
  });

  String get durationFormatted {
    final m = durationSeconds ~/ 60;
    final s = (durationSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class PranksData {
  static const List<Prank> all = [
    Prank(
      id: 'gussa_abbu',
      title: 'Gussa Wala Abbu',
      subtitle: 'Angry father · Punjabi',
      description:
          '"A father finds out you called his daughter and hung up. Now he\'s coming for you with his danda and his whole pind."',
      emoji: '😡',
      category: 'Papa',
      language: 'Punjabi',
      durationSeconds: 94,
      rating: 4.9,
      reviewsCount: 12453,
      playsCount: 98000,
      audioAsset: 'audio/gussa_abbu.mp3',
      isTrending: true,
      ageRating: 13,
      gradientColors: [Color(0xFFFF4500), Color(0xFF991A00)],
    ),
    Prank(
      id: 'rishta_aunty',
      title: 'Rishta Aunty',
      subtitle: 'Marriage aunty · Urdu',
      description:
          '"An aunty has a perfect rishta for you and won\'t take no for an answer. She already spoke to your mother."',
      emoji: '💍',
      category: 'Rishta',
      language: 'Urdu',
      durationSeconds: 130,
      rating: 4.8,
      reviewsCount: 8932,
      playsCount: 72000,
      audioAsset: 'audio/rishta_aunty.mp3',
      isTrending: true,
      ageRating: 13,
      gradientColors: [Color(0xFFFF2E6A), Color(0xFF8A0033)],
    ),
    Prank(
      id: 'police_wala',
      title: 'Police Wala',
      subtitle: 'Fake cop · Urdu',
      description:
          '"A police officer is calling about a complaint filed in your name. He needs answers NOW or he\'s coming to your house."',
      emoji: '👮',
      category: 'Police',
      language: 'Urdu',
      durationSeconds: 105,
      rating: 4.7,
      reviewsCount: 6421,
      playsCount: 54000,
      audioAsset: 'audio/police_wala.mp3',
      isTrending: false,
      ageRating: 13,
      gradientColors: [Color(0xFF2E4FFF), Color(0xFF001A8A)],
    ),
    Prank(
      id: 'lottery_scam',
      title: 'Lottery Winner!',
      subtitle: 'Fake lottery · Urdu',
      description:
          '"Mubarak ho! You\'ve won 50 lakh rupees! Just send your bank details and a small processing fee..."',
      emoji: '💰',
      category: 'Lottery',
      language: 'Urdu',
      durationSeconds: 88,
      rating: 4.6,
      reviewsCount: 4210,
      playsCount: 41000,
      audioAsset: 'audio/lottery_scam.mp3',
      isTrending: false,
      ageRating: 13,
      gradientColors: [Color(0xFFFFD700), Color(0xFFB8860B)],
    ),
    Prank(
      id: 'bank_block',
      title: 'Bank Manager',
      subtitle: 'Account blocked · Urdu',
      description:
          '"Your account has been blocked for suspicious activity. We need your card number and PIN to unblock it immediately."',
      emoji: '🏦',
      category: 'Bank',
      language: 'Urdu',
      durationSeconds: 112,
      rating: 4.5,
      reviewsCount: 3890,
      playsCount: 38000,
      audioAsset: 'audio/bank_block.mp3',
      isTrending: false,
      ageRating: 13,
      gradientColors: [Color(0xFF00B894), Color(0xFF00664D)],
    ),
    Prank(
      id: 'pizza_order',
      title: 'Wrong Pizza',
      subtitle: 'Food delivery · Punjabi',
      description:
          '"Your order of 47 pizzas is ready for delivery. Total 18,500 rupees. Cash only please."',
      emoji: '🍕',
      category: 'Food',
      language: 'Punjabi',
      durationSeconds: 76,
      rating: 4.4,
      reviewsCount: 2150,
      playsCount: 22000,
      audioAsset: 'audio/pizza_order.mp3',
      isTrending: false,
      ageRating: 13,
      gradientColors: [Color(0xFFE74C3C), Color(0xFF8B0000)],
    ),
  ];

  static List<Prank> get trending => all.where((p) => p.isTrending).toList();

  static Prank? byId(String id) {
    try {
      return all.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<PrankCategory> get categories => const [
        PrankCategory(id: 'Police', name: 'Police', emoji: '👮'),
        PrankCategory(id: 'Rishta', name: 'Rishta', emoji: '💍'),
        PrankCategory(id: 'Bank', name: 'Bank', emoji: '🏦'),
        PrankCategory(id: 'Food', name: 'Food', emoji: '🍕'),
        PrankCategory(id: 'Lottery', name: 'Lottery', emoji: '💰'),
        PrankCategory(id: 'Papa', name: 'Papa', emoji: '👨'),
      ];
}

class PrankCategory {
  final String id;
  final String name;
  final String emoji;
  const PrankCategory({required this.id, required this.name, required this.emoji});
}
