import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:pomodoro_app/provider/timer_provider.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A0140),
      body: Center(
        child: Consumer<TimerProvider>(
          builder: (context, timer, child) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                timer.phase,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              CircularPercentIndicator(
                radius: 150,
                circularStrokeCap: CircularStrokeCap.round,
                lineWidth: 30,
                arcBackgroundColor: Colors.grey.shade100,
                arcType: ArcType.FULL,
                percent: timer.progress,
                center: Text(
                  timer.formattedTime,
                  style: TextStyle(color: Colors.white, fontSize: 36),
                ),
                progressColor: Colors.orange,
              ),
              const SizedBox(height: 40),
              IconButton(
                onPressed: timer.toggleTimer,
                icon: Icon(
                  timer.isRunning ? Icons.pause : Icons.play_arrow,
                  size: 80,
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF2E0275),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, -4),
            ),
          ],
        ),

          child: BottomNavigationBar(
            backgroundColor: Color(0xFF1A0140),
            type: BottomNavigationBarType.fixed,
            currentIndex: 1,
            selectedItemColor: Colors.redAccent,
            unselectedItemColor: Colors.grey.shade500,
            showUnselectedLabels: true,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
            onTap: (index) {
              if (index == 0) {
                Navigator.pushNamed(context, '/settings');
              }
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                activeIcon: Icon(Icons.settings),
                label: "Settings",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.timer_outlined),
                activeIcon: Icon(Icons.timer),
                label: "Timer",
              ),
            ],
          ),
        ),


    );
  }
}
