import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testm/screens/start/screen/widget/ctext.dart';
import 'package:testm/theme/app_color.dart';

class ThreeScreen extends StatelessWidget {
  const ThreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.pinkPro,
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
                  // Using Group.svg as placeholder for Pink screen icon
                  child: SvgPicture.asset("assets/svg/Group.svg", color: AppColor.pinkPro), 
                ),
              ),
            ),
            SizedBox(height: 50),
            Ctext(
              color: AppColor.white,
              fontSize: 35,
              fontWeight: FontWeight.bold,
              textS: "انضم لمجتمعنا",
            ),
            SizedBox(height: 30),
            Ctext(
              color: AppColor.white,
              fontSize: 20,
              fontWeight: null,
              textS: "كن جزءاً من شيء أكبر",
            ),
             SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Ctext(
                color: AppColor.white.withOpacity(0.8),
                fontSize: 16,
                fontWeight: null,
                textS: "انضم لآلاف الأشخاص المتعاطفين الذين يصنعون فرقاً حقيقياً. معاً، يمكننا خلق عالم لا يُترك فيه أحد خلفنا.",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
