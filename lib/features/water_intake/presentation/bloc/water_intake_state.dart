part of 'water_intake_bloc.dart';

abstract class WaterIntakeState {}

class WaterIntakeInitial extends WaterIntakeState {}

class WaterIntakeLoaded extends WaterIntakeState {
  final int totalIntake;
  final int dailyGoal;

  WaterIntakeLoaded({required this.totalIntake, required this.dailyGoal});
}

class WaterIntakeUpdated extends WaterIntakeState {
  final int totalIntake;
  final int dailyGoal;

  WaterIntakeUpdated({required this.totalIntake, required this.dailyGoal});
}
