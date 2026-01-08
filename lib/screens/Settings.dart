import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/timer_provider.dart' show TimerProvider;

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget buildSlider(
        String label,
        double value,
        ValueChanged<double> onChanged, {
          double max = 60,
  }
) {
    return Column(
      crossAxisAlignment:  CrossAxisAlignment.start,
    children: [
      Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Text('$label: ${value.toInt()}'),
        ),
      Slider(value: value, onChanged: onChanged, min: 1, max: max, divisions: (max - 1).toInt(),
            label: '${value.toInt()}',)
    ]
    );
  }

  @override
  Widget build(BuildContext context) {

    final timer = Provider.of<TimerProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFF1A0140), // added background
      appBar: AppBar(title: Text('Settings'), centerTitle: false),
      body: Column(children: [
        buildSlider('Focus Time', (timer.focusTime ~/ 60).toDouble(), (val) {
            timer.setFocusTime(val.toInt() * 60);
        }),
        buildSlider('Short Time', (timer.shortTime ~/ 60).toDouble(), (val) {
          timer.setShortTime(val.toInt() * 60);
        }),
        buildSlider('Long Time', (timer.longBreak ~/ 60).toDouble(), (val) {
          timer.setLongBreak(val.toInt() * 60);
        }),
        buildSlider('Interval', timer.interval.toDouble(), (val) {
          timer.setIntervals(val.toInt());
        }, max: 6),
      ],),
    );
  }
}
