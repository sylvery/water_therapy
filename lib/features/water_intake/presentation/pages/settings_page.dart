import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/water_intake_bloc.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late int _dailyGoal;

  @override
  void initState() {
    super.initState();
    final state = context.read<WaterIntakeBloc>().state;
    if (state is WaterIntakeLoaded) {
      _dailyGoal = state.dailyGoal;
    } else if (state is WaterIntakeUpdated) {
      _dailyGoal = state.dailyGoal;
    } else {
      _dailyGoal = 2000;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Water Goal',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text('Current goal: $_dailyGoal ml'),
            SizedBox(height: 16),
            Slider(
              value: _dailyGoal.toDouble(),
              min: 1000,
              max: 4000,
              divisions: 30,
              label: '${_dailyGoal}ml',
              onChanged: (value) {
                setState(() {
                  _dailyGoal = value.toInt();
                });
              },
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _dailyGoal = 1500;
                    });
                  },
                  child: Text('1.5L'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _dailyGoal = 2000;
                    });
                  },
                  child: Text('2L'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _dailyGoal = 2500;
                    });
                  },
                  child: Text('2.5L'),
                ),
              ],
            ),
            SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<WaterIntakeBloc>().add(UpdateDailyGoalEvent(_dailyGoal));
                  Navigator.of(context).pop();
                },
                child: Text('Save Settings'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}