import '../../../shared/models/industry.dart';
import 'banking_finance_data.dart';
import 'education_data.dart';
import 'healthcare_data.dart';
import 'hospitality_data.dart';
import 'it_software_data.dart';
import 'logistics_data.dart';
import 'manufacturing_data.dart';
import 'marketing_agencies_data.dart';
import 'real_estate_data.dart';
import 'retail_data.dart';

final List<Industry> allIndustriesCatalog = List<Industry>.unmodifiable([
  educationIndustry,
  healthcareIndustry,
  retailIndustry,
  realEstateIndustry,
  hospitalityIndustry,
  itSoftwareIndustry,
  manufacturingIndustry,
  logisticsIndustry,
  bankingFinanceIndustry,
  marketingAgenciesIndustry,
]);
