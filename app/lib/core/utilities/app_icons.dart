import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../shared/models/enums.dart';
import '../theme/app_colors.dart';

class AppIcons {
  AppIcons._();

  static IconData forIndustry(String industryId) {
    switch (industryId) {
      case 'education':
        return LucideIcons.graduationCap;
      case 'healthcare':
        return LucideIcons.heartPulse;
      case 'retail':
        return LucideIcons.shoppingBag;
      case 'real-estate':
        return LucideIcons.building2;
      case 'hospitality':
        return LucideIcons.bedDouble;
      case 'it-software':
        return LucideIcons.codeXml;
      case 'manufacturing':
        return LucideIcons.factory;
      case 'logistics':
        return LucideIcons.truck;
      case 'banking-finance':
        return LucideIcons.landmark;
      case 'marketing-agencies':
        return LucideIcons.megaphone;
      default:
        return LucideIcons.layers;
    }
  }

  static Color colorForIndustry(String industryId) {
    switch (industryId) {
      case 'education':
      case 'it-software':
      case 'marketing-agencies':
        return AppColors.secondary;
      case 'healthcare':
      case 'logistics':
      case 'banking-finance':
      case 'real-estate':
      case 'hospitality':
      case 'retail':
      case 'manufacturing':
      default:
        return AppColors.primary;
    }
  }

  static IconData forDepartment(DepartmentType type) {
    switch (type) {
      case DepartmentType.hr:
        return LucideIcons.users;
      case DepartmentType.sales:
        return LucideIcons.trendingUp;
      case DepartmentType.marketing:
        return LucideIcons.megaphone;
      case DepartmentType.operations:
        return LucideIcons.settings;
      case DepartmentType.finance:
        return LucideIcons.wallet;
    }
  }

  static Color colorForDepartment(DepartmentType type) {
    switch (type) {
      case DepartmentType.hr:
        return AppColors.secondary;
      case DepartmentType.sales:
        return AppColors.primary;
      case DepartmentType.marketing:
        return const Color(0xFF6D28D9);
      case DepartmentType.operations:
        return const Color(0xFF0284C7);
      case DepartmentType.finance:
        return const Color(0xFF059669);
    }
  }

  static Color colorForPriority(PriorityLevel level) {
    switch (level) {
      case PriorityLevel.critical:
        return AppColors.critical;
      case PriorityLevel.high:
        return AppColors.high;
      case PriorityLevel.medium:
        return AppColors.medium;
      case PriorityLevel.low:
        return AppColors.low;
    }
  }

  static Color colorForComplexity(ComplexityLevel level) {
    switch (level) {
      case ComplexityLevel.low:
        return AppColors.low;
      case ComplexityLevel.medium:
        return AppColors.high;
      case ComplexityLevel.high:
        return AppColors.critical;
    }
  }
}
