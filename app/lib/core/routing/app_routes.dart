class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String industries = '/industries';
  static const String problems = '/problems';
  static const String about = '/about';

  static String industryDetail(String industryId) => '/industries/$industryId';
  static String problemDetail(String problemId) => '/problems/$problemId';

  static String problemsWithFilter({
    String? industryId,
    String? departmentId,
    String? query,
  }) {
    final params = <String, String>{};
    if (industryId != null && industryId.isNotEmpty) {
      params['industry'] = industryId;
    }
    if (departmentId != null && departmentId.isNotEmpty) {
      params['dept'] = departmentId;
    }
    if (query != null && query.isNotEmpty) {
      params['q'] = query;
    }
    if (params.isEmpty) return problems;
    return Uri(path: problems, queryParameters: params).toString();
  }
}
