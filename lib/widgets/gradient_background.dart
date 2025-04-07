import 'package:flutter/material.dart';
import 'package:weather_app_v2/const.dart';

BoxDecoration Gradient_Background() {
  return const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.color1, AppColors.color2, AppColors.color3],
    ),
  );
}
