// // // core/theme/app_colors.dart
// // import 'package:flutter/material.dart';
// //
// // class AppColors {
// //   AppColors._();
// //
// //   // Brand
// //   static const gold = Color(0xFFC9A24B);        // ذهبي أساسي
// //   static const goldDark = Color(0xFF9C7B34);     // hover/pressed
// //   static const goldLight = Color(0xFFE3C97C);    // تمييز خفيف
// //
// //   static const navy = Color(0xFF0B1930);         // كحلي عميق - خلفية أساسية
// //   static const navySurface = Color(0xFF13233F);  // سطح مرتفع (كروت)
// //   static const navySurface2 = Color(0xFF1A2E4F);
// //
// //   static const grey = Color(0xFF8A8F98);         // رمادي - نص ثانوي
// //   static const greyLight = Color(0xFFB8BCC4);
// //
// //   // Text
// //   static const textPrimary = Color(0xFFF3F1EC);
// //   static const textSecondary = grey;
// //
// //   // Semantic
// //   static const success = Color(0xFF3C9D6E);
// //   static const error = Color(0xFFC0392B);
// //   static const border = Color(0xFF23324F);
// // }
// // core/theme/app_colors.dart
// import 'package:flutter/material.dart';
//
// class AppColors {
//   AppColors._();
//
//   // Brand
//   static const gold = Color(0xFFD4AF37);        // ذهبي أكثر إشراقاً من قبل
//   static const goldDark = Color(0xFFA6842A);     // hover/pressed
//   static const goldLight = Color(0xFFE9CE6E);    // تمييز خفيف / توهج
//
//   // بدّلنا الكحلي بفحمي دافئ - نفس الأسماء بالضبط، فمافي أي ملف تاني رح ينكسر
//   static const navy = Color(0xFF1A1714);         // فحمي دافئ عميق - خلفية أساسية
//   static const navySurface = Color(0xFF241F19);  // سطح مرتفع (كروت)
//   static const navySurface2 = Color(0xFF2E2721);
//
//   static const grey = Color(0xFFA89B85);         // رمادي دافئ (بدل الرمادي البارد)
//   static const greyLight = Color(0xFFC4B9A5);
//
//   // Text
//   static const textPrimary = Color(0xFFF5EFE0);  // عاجي دافئ بدل أبيض بارد
//   static const textSecondary = grey;
//
//   // Semantic
//   static const success = Color(0xFF3C9D6E);
//   static const error = Color(0xFFC0392B);
//   static const border = Color(0xFF3A322A);
// }
// core/theme/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const gold = Color(0xFFD4AF37);
    static const goldDark = Color(0xFFA6842A);
  static const goldLight = Color(0xFFE9CE6E);

  // أسود محايد حقيقي (مش دافئ/بني) - نفس الأسماء
  static const navy = Color(0xFF121212);         // أسود محايد عميق
  static const navySurface = Color(0xFF1C1C1C);  // سطح مرتفع
  static const navySurface2 = Color(0xFF262626);

  static const grey = Color(0xFF9C9690);         // رمادي محايد (دفء خفيف جداً فقط)
  static const greyLight = Color(0xFFBEB8B0);

  // Text
  static const textPrimary = Color(0xFFF2F0EB);  // أبيض دافئ خفيف جداً، مش أصفر
  static const textSecondary = grey;

  // Semantic
  static const success = Color(0xFF3C9D6E);
  static const error = Color(0xFFC0392B);
  static const border = Color(0xFF2E2E2E);
}