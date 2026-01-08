import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A0140), // added background
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 60),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (index) {
                  setState(() {
                    onLastPage = (index == 2);
                  });
                },
                controller: _controller,
                children: [
                  // Page 1
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        'https://www.pngall.com/wp-content/uploads/12/Illustration-PNG.png',
                        height: 500,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Plan your work',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                  // Page 2
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/image/stay_focused.png', height: 500),
                      const SizedBox(height: 20),
                      const Text(
                        'Stay focused',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                  // Page 3
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/image/take_a_break.png', height: 500),
                      const SizedBox(height: 20),
                      const Text(
                        'Take a break',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ],
              ),
            ),
            // SmoothPageIndicator
            Padding(
              padding: const EdgeInsets.all(20),
              child: SmoothPageIndicator(
                controller: _controller,
                count: 3,
                effect: const WormEffect(
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                  dotHeight: 12,
                  dotWidth: 12,
                ),
              ),
            ),
            const SizedBox(height: 30),
            onLastPage
                ? Directionality(
                    textDirection: TextDirection.rtl,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 70),
                      ),
                      onPressed: () async {
                        final prefs =  await SharedPreferences.getInstance();
                        await prefs.setBool('isFirstTime', false);
                        if(context.mounted){
                          Navigator.pushReplacementNamed(context, '/home');
                        }
                      },
                      label: Text(
                        'Get Started',
                        style: TextStyle(fontSize: 20),
                      ),
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  )
                : Directionality(
                    textDirection: TextDirection.rtl,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 70),
                      ),
                      onPressed: () {
                        _controller.nextPage(
                          duration: Duration(microseconds: 500),
                          curve: Curves.easeIn,
                        );
                      },
                      label: Text('Next', style: TextStyle(fontSize: 20)),
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
