import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testm/screens/start/screen/widget/ctext.dart';
import 'package:testm/theme/app_color.dart';

class OneScreen extends StatelessWidget {
  const OneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.greenPro,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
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
              fontSize: 35,
              fontWeight: FontWeight.bold,
              textS: "أصنع الفرق",
            ),
            SizedBox(height: 30),
            Ctext(
              color: AppColor.white,
              fontSize: 20,
              fontWeight: null,
              textS: "ساعد المحتاجين بنقرة واحدة",
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Ctext(
                color: AppColor.white.withOpacity(0.8),
                fontSize: 16,
                fontWeight: null,
                textS: "عندما ترى شخصاً محتاجاً، أبلغ عن موقعه فوراً. فعلك البسيط يمكن أن يجلب الأمل والدعم لمن يحتاجونه أكثر.",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
