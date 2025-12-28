class WaterIntakeModel {
  final int totalIntake;
  final int dailyGoal;
  final DateTime lastResetDate;

  WaterIntakeModel({
    required this.totalIntake,
    required this.dailyGoal,
    required this.lastResetDate,
  });

  // Create from JSON for persistence
  factory WaterIntakeModel.fromJson(Map<String, dynamic> json) {
    return WaterIntakeModel(
      totalIntake: json['totalIntake'] ?? 0,
      dailyGoal: json['dailyGoal'] ?? 2000,
      lastResetDate: DateTime.parse(json['lastResetDate'] ?? DateTime.now().toIso8601String()),
    );
  }

  // Convert to JSON for persistence
  Map<String, dynamic> toJson() {
    return {
      'totalIntake': totalIntake,
      'dailyGoal': dailyGoal,
      'lastResetDate': lastResetDate.toIso8601String(),
    };
  }

  // Copy with new values
  WaterIntakeModel copyWith({
    int? totalIntake,
    int? dailyGoal,
    DateTime? lastResetDate,
  }) {
    return WaterIntakeModel(
      totalIntake: totalIntake ?? this.totalIntake,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      lastResetDate: lastResetDate ?? this.lastResetDate,
    );
  }
}