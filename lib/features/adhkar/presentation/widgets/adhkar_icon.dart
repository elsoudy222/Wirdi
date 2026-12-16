import 'package:flutter/material.dart';

/// تحويل اسم الأيقونة المحفوظ في بيانات الأذكار إلى أيقونة فعلية.
IconData adhkarIcon(String name) {
  return switch (name) {
    'wb_sunny' => Icons.wb_sunny,
    'nightlight' => Icons.nightlight_round,
    'mosque' => Icons.mosque,
    'bedtime' => Icons.bedtime,
    'alarm' => Icons.alarm,
    'flight' => Icons.flight,
    'restaurant' => Icons.restaurant,
    'home' => Icons.home,
    'menu_book' => Icons.menu_book,
    'shield' => Icons.shield,
    _ => Icons.auto_stories,
  };
}
