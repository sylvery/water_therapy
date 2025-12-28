import 'package:shared_preferences/shared_preferences.dart';
import '../models/water_intake_model.dart';

abstract class WaterIntakeRepository {
  Future<WaterIntakeModel> getWaterIntakeData();
  Future<void> saveWaterIntakeData(WaterIntakeModel data);
  Future<void> resetDailyIntake();
}

class WaterIntakeRepositoryImpl implements WaterIntakeRepository {
  static const String _key = 'water_intake_data';

  @override
  Future<WaterIntakeModel> getWaterIntakeData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);

    if (data != null) {
      final model = WaterIntakeModel.fromJson(data as Map<String, dynamic>);
      // Check if we need to reset for new day
      final now = DateTime.now();
      if (now.day != model.lastResetDate.day ||
          now.month != model.lastResetDate.month ||
          now.year != model.lastResetDate.year) {
        // Reset intake for new day
        final resetModel = model.copyWith(totalIntake: 0, lastResetDate: now);
        await saveWaterIntakeData(resetModel);
        return resetModel;
      }
      return model;
    } else {
      // Return default model
      final defaultModel = WaterIntakeModel(
        totalIntake: 0,
        dailyGoal: 2000,
        lastResetDate: DateTime.now(),
      );
      await saveWaterIntakeData(defaultModel);
      return defaultModel;
    }
  }

  @override
  Future<void> saveWaterIntakeData(WaterIntakeModel data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, data.toJson().toString());
  }

  @override
  Future<void> resetDailyIntake() async {
    final currentData = await getWaterIntakeData();
    final resetData = currentData.copyWith(
      totalIntake: 0,
      lastResetDate: DateTime.now(),
    );
    await saveWaterIntakeData(resetData);
  }
}