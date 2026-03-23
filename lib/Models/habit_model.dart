import 'package:cloud_firestore/cloud_firestore.dart';

class HabitModel {
  final String id;
  final String title;
  final String icon;
  final int target;
  final int progress;
  final String unit;
  final Timestamp createdAt;

  HabitModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.target,
    required this.progress,
    required this.unit,
    required this.createdAt,
  });

  /// 🔽 Convert Firestore document → HabitModel
  factory HabitModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return HabitModel(
      id: doc.id,
      title: data['title'] ?? '',
      icon: data['icon'] ?? '',
      target: data['target'] ?? 0,
      progress: data['progress'] ?? 0,
      unit: data['unit'] ?? '',
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  /// 🔼 Convert HabitModel → Firestore map
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'icon': icon,
      'target': target,
      'progress': progress,
      'unit': unit,
      'createdAt': createdAt,
    };
  }
}
