import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

Widget buildGetStart(String image, String title, String subtext,){
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [

      // LOTTIE ANIMATION
      Lottie.asset(
        image,
        width: 260,
        height: 260,
        fit: BoxFit.contain,
        repeat: true,
      ),

      const SizedBox(height: 30),

      // TITLE
       Text(
       title,
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: Color(0xFF111111),
        ),
      ),

      const SizedBox(height: 10),

      // SUBTITLE
       Padding(
        padding: EdgeInsets.symmetric(horizontal: 40),
        child: Text(
          subtext,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
            height: 1.5,
          ),
        ),
      ),
    ],
  );
}