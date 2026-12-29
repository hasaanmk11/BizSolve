enum DepartmentType {
  hr('hr', 'Human Resources', 'HR', 'Talent, onboarding, workforce & compliance'),
  sales('sales', 'Sales', 'Sales', 'Pipeline, conversion, quoting & account growth'),
  marketing('marketing', 'Marketing', 'Marketing', 'Demand, campaigns, attribution & content'),
  operations('operations', 'Operations', 'Operations', 'Service delivery, logistics & process execution'),
  finance('finance', 'Finance', 'Finance', 'Billing, reconciliation, forecasting & controls');

  const DepartmentType(this.id, this.label, this.shortLabel, this.description);

  final String id;
  final String label;
  final String shortLabel;
  final String description;

  static DepartmentType fromId(String id) {
    return DepartmentType.values.firstWhere(
      (d) => d.id == id.toLowerCase(),
      orElse: () => DepartmentType.hr,
    );
  }
}

enum PriorityLevel {
  critical('critical', 'Critical', 4),
  high('high', 'High', 3),
  medium('medium', 'Medium', 2),
  low('low', 'Low', 1);

  const PriorityLevel(this.id, this.label, this.weight);

  final String id;
  final String label;
  final int weight;

  static PriorityLevel fromId(String id) {
    return PriorityLevel.values.firstWhere(
      (p) => p.id == id.toLowerCase(),
      orElse: () => PriorityLevel.medium,
    );
  }
}

enum ComplexityLevel {
  low('low', 'Low', 1),
  medium('medium', 'Medium', 2),
  high('high', 'High', 3);

  const ComplexityLevel(this.id, this.label, this.weight);

  final String id;
  final String label;
  final int weight;
}

enum OccurrenceFrequency {
  continuous('Continuous'),
  daily('Daily'),
  weekly('Weekly'),
  monthly('Monthly'),
  quarterly('Quarterly'),
  seasonal('Seasonal');

  const OccurrenceFrequency(this.label);

  final String label;
}
