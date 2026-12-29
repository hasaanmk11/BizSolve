import 'dart:ui';

import '../../shared/models/enums.dart';

class Formatters {
  Formatters._();

  static Color hexToColor(int hex) => Color(hex);

  static String pluralize(int count, String singular, [String? plural]) {
    if (count == 1) return '$count $singular';
    return '$count ${plural ?? '${singular}s'}';
  }

  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength).trimRight()}…';
  }

  static String departmentShortTag(DepartmentType type) => type.shortLabel;
}
