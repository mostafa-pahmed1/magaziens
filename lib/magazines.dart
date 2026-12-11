import 'package:flutter/material.dart';

class Magazines extends StatelessWidget {
  const Magazines({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Padding(
        padding: const EdgeInsets.only(top: 65, right: 11, left: 11),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .end,
              children: [
                MagazineHead(
                  backgroundColor: Color(0xffFFFFFF),
                  textColor: Color(0xffF3201E),
                  title: "الاخبار",
                ),
                SizedBox(width: 12),
                MagazineHead(
                  title: "المجلات",
                  backgroundColor: Color(0xffF3201E),
                  textColor: Color(0xffFFFFFF),
                ),
              ],
            ),
            SizedBox(height: 17),
            Row(
              children: [
                PhotoWidget(
                  photo: "asset/images/Ai.png",
                  title: "مجلة التكنولوجيا",
                  textHorizontal: 27,
                ),

                PhotoWidget(
                  photo: "asset/images/Personal.png",
                  title: "مجلة السياسة",
                  textHorizontal: 33,
                ),
              ],
            ),

            Row(
              children: [
                PhotoWidget(
                  photo: "asset/images/Tourism.png",
                  title: "مجلة السياحة",
                  textHorizontal: 35,
                ),

                PhotoWidget(
                  photo: "asset/images/Sports.png",
                  title: "مجلة الرياضة",
                  textHorizontal: 35,
                ),
              ],
            ),

            Row(
              children: [
                PhotoWidget(
                  photo: "asset/images/Hobbies.png",
                  title: "مجلة حواء",
                  textHorizontal: 45,
                ),

                PhotoWidget(
                  photo: "asset/images/Health.png",
                  title: "مجلة الصحة",
                  textHorizontal: 40,
                ),
              ],
            ),

            Row(
              children: [
                PhotoWidget(
                  photo: "asset/images/Economy.png",
                  title: "مجلة الاقتصاد",
                  textHorizontal: 34,
                ),

                PhotoWidget(
                  photo: "asset/images/Cars.png",
                  title: "مجلة السيارات",
                  textHorizontal: 31,
                ),
              ],
            ),

            Row(
              children: [
                PhotoWidget(
                  photo: "asset/images/Art.png",
                  title: "مجلة الفن",
                  textHorizontal: 46,
                ),

                PhotoWidget(
                  photo: "asset/images/Food.png",
                  title: "مجلة الطعام",
                  textHorizontal: 40,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PhotoWidget extends StatelessWidget {
  const PhotoWidget({
    super.key,
    required this.photo,
    required this.title,
    required this.textHorizontal,
  });
  final String photo;
  final String title;
  final double textHorizontal;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(photo, width: double.infinity),

          Container(
            margin: EdgeInsets.symmetric(vertical: 12),
            color: Color(0xffF51111).withValues(alpha: 0.9),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: textHorizontal,
                vertical: 1.0,
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MagazineHead extends StatelessWidget {
  const MagazineHead({
    super.key,
    required this.title,
    required this.backgroundColor,
    required this.textColor,
  });
  final String title;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffF3201E)),
        color: backgroundColor,
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 50, vertical: 13),
        child: Text(
          title,
          style: TextStyle(color: textColor, fontSize: 16, fontWeight: .w500),
        ),
      ),
    );
  }
}
