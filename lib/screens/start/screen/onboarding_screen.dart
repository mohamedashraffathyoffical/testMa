import 'package:flutter/material.dart';
import 'package:testm/screens/start/screen/one_screen.dart';
import 'package:testm/screens/start/screen/tow_screen.dart';
import 'package:testm/screens/start/screen/three.dart';
import 'package:testm/theme/app_color.dart';
import 'package:testm/screens/auth/login_screen.dart'; // I will create this next

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            children: const [
              OneScreen(),
              TowScreen(),
              ThreeScreen(),
            ],
          ),
          // Skip Button
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: Text(
                "تخطي",
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Bottom Controls
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Next/Start Button
                ElevatedButton(
                  onPressed: () {
                    if (_currentIndex == 2) {
                       Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.white,
                    foregroundColor: _getCurrentColor(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back, size: 18), // Arabic RTL arrow
                      SizedBox(width: 5),
                      Text(
                        _currentIndex == 2 ? "ابدأ الآن" : "متابعة",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                // Dots Indicator
                Row(
                  children: List.generate(3, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentIndex == index
                            ? AppColor.white
                            : AppColor.white.withOpacity(0.5),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getCurrentColor() {
    if (_currentIndex == 0) return AppColor.greenPro;
    if (_currentIndex == 1) return AppColor.bluePro;
    return AppColor.pinkPro;
  }
}
