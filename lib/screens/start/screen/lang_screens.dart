import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testm/screens/start/screen/onboarding_screen.dart';
import 'package:testm/screens/start/screen/widget/ctext.dart';
import 'package:testm/theme/app_color.dart';

class LangScreens extends StatelessWidget {
  const LangScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.greenPro,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(200),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withOpacity(.1),
                    spreadRadius: 1,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: SvgPicture.asset("assets/svg/Volunteer activism.svg"),
              ),
            ),
            SizedBox(height: 50),
            Ctext(
              color: AppColor.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              textS: "Welcome to Malath",
            ),
            SizedBox(height: 10),
            Ctext(
              color: AppColor.white.withOpacity(0.8),
              fontSize: 16,
              fontWeight: null,
              textS: "Choose your preferred language",
            ),
            SizedBox(height: 50),
            _buildLangButton(context, "العربية", "Arabic", "🇸🇦"),
            SizedBox(height: 20),
            _buildLangButton(context, "English", "English", "🇬🇧"),
          ],
        ),
      ),
    );
  }

  Widget _buildLangButton(BuildContext context, String title, String subtitle, String flag) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 40),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.arrow_back_ios, size: 16, color: AppColor.greenPro),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.black,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            Text(
              flag,
              style: TextStyle(fontSize: 30),
            ),
          ],
        ),
      ),
    );
  }
}
