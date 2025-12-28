part of 'water_intake_bloc.dart';

abstract class WaterIntakeEvent {}

class LoadWaterIntakeEvent extends WaterIntakeEvent {}

class AddWaterIntakeEvent extends WaterIntakeEvent {
  final int amount;
  AddWaterIntakeEvent(this.amount);
}

class ResetWaterIntakeEvent extends WaterIntakeEvent {}

class UpdateDailyGoalEvent extends WaterIntakeEvent {
  final int newGoal;
  UpdateDailyGoalEvent(this.newGoal);
}
