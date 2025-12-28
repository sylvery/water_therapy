import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/getwidget.dart';
// import 'package:water_intake_app/blocs/water_intake_bloc.dart';
// import 'package:water_intake_app/widgets/progress_chart_widget.dart';
// import 'package:water_intake_app/widgets/water_intake_button.dart';
import 'package:water_therapy/features/water_intake/presentation/bloc/water_intake_bloc.dart';
import 'package:water_therapy/features/water_intake/presentation/pages/settings_page.dart';
import 'package:water_therapy/features/water_intake/presentation/widgets/progress_chart_widget.dart';
import 'package:water_therapy/features/water_intake/presentation/widgets/water_intake_button.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Water Intake Tracker'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<WaterIntakeBloc, WaterIntakeState>(
        builder: (context, state) {
          if (state is WaterIntakeLoaded || state is WaterIntakeUpdated) {
            final totalIntake = state is WaterIntakeLoaded ? state.totalIntake : (state as WaterIntakeUpdated).totalIntake;
            final dailyGoal = state is WaterIntakeLoaded ? state.dailyGoal : (state as WaterIntakeUpdated).dailyGoal;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Intake display
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            '$totalIntake ml / $dailyGoal ml',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: totalIntake / dailyGoal,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ProgressChartWidget(totalIntake: totalIntake, dailyGoal: dailyGoal),
                  SizedBox(height: 20),
                  WaterIntakeButton(),
                ],
              ),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
