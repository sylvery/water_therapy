import 'package:bloc/bloc.dart';
import '../../data/repositories/water_intake_repository.dart';

part 'water_intake_event.dart';
part 'water_intake_state.dart';

class WaterIntakeBloc extends Bloc<WaterIntakeEvent, WaterIntakeState> {
  final WaterIntakeRepository repository;
  late int totalIntake;
  late int dailyGoal;

  WaterIntakeBloc({required this.repository}) : super(WaterIntakeInitial()) {
    add(LoadWaterIntakeEvent());
  }

  @override
  Stream<WaterIntakeState> mapEventToState(WaterIntakeEvent event) async* {
    if (event is LoadWaterIntakeEvent) {
      final data = await repository.getWaterIntakeData();
      totalIntake = data.totalIntake;
      dailyGoal = data.dailyGoal;
      yield WaterIntakeLoaded(totalIntake: totalIntake, dailyGoal: dailyGoal);
    } else if (event is AddWaterIntakeEvent) {
      totalIntake += event.amount;
      final updatedData = await repository.getWaterIntakeData();
      final newData = updatedData.copyWith(totalIntake: totalIntake);
      await repository.saveWaterIntakeData(newData);
      yield WaterIntakeUpdated(totalIntake: totalIntake, dailyGoal: dailyGoal);
    } else if (event is ResetWaterIntakeEvent) {
      await repository.resetDailyIntake();
      totalIntake = 0;
      yield WaterIntakeUpdated(totalIntake: totalIntake, dailyGoal: dailyGoal);
    } else if (event is UpdateDailyGoalEvent) {
      dailyGoal = event.newGoal;
      final updatedData = await repository.getWaterIntakeData();
      final newData = updatedData.copyWith(dailyGoal: dailyGoal);
      await repository.saveWaterIntakeData(newData);
      yield WaterIntakeUpdated(totalIntake: totalIntake, dailyGoal: dailyGoal);
    }
  }
}
