import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testm/screens/start/screen/widget/ctext.dart';
import 'package:testm/theme/app_color.dart';

class TowScreen extends StatelessWidget {
  const TowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bluePro,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: AppColor.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(200),
              ),
              child: Container(
                 margin: EdgeInsets.all(20),
                 decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  // Using Vector.svg as placeholder for Blue screen icon
                  child: SvgPicture.asset("assets/svg/Vector.svg", color: AppColor.bluePro), 
                ),
              ),
            ),
            SizedBox(height: 50),
            Ctext(
              color: AppColor.white,
              fontSize: 35,
              fontWeight: FontWeight.bold,
              textS: "احصل على أجر مستمر",
            ),
            SizedBox(height: 30),
            Ctext(
              color: AppColor.white,
              fontSize: 20,
              fontWeight: null,
              textS: "كل عمل خير يُحسب لك",
            ),
             SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Ctext(
                color: AppColor.white.withOpacity(0.8),
                fontSize: 16,
                fontWeight: null,
                textS: "كل بلاغ تقوم به هو حسنة جارية تستمر في نفعك. ساعد الآخرين واحصل على ثواب دائم.",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
