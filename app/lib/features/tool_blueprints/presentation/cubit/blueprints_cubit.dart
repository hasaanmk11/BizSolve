import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/models/enums.dart';
import '../../../../shared/models/tool_blueprint.dart';
import '../../domain/blueprint_repository.dart';

class BlueprintsState extends Equatable {
  const BlueprintsState({
    required this.allBlueprints,
    required this.filteredBlueprints,
    this.complexityFilter,
    this.query = '',
  });

  final List<ToolBlueprint> allBlueprints;
  final List<ToolBlueprint> filteredBlueprints;
  final ComplexityLevel? complexityFilter;
  final String query;

  @override
  List<Object?> get props => [filteredBlueprints, complexityFilter, query];
}

class BlueprintsCubit extends Cubit<BlueprintsState> {
  BlueprintsCubit(BlueprintRepository repository)
      : super(
          BlueprintsState(
            allBlueprints: repository.getAll(),
            filteredBlueprints: repository.getAll(),
          ),
        );

  void updateQuery(String query) {
    _apply(query: query, complexity: state.complexityFilter);
  }

  void selectComplexity(ComplexityLevel? complexity) {
    _apply(query: state.query, complexity: complexity);
  }

  void reset() {
    _apply(query: '', complexity: null);
  }

  void _apply({required String query, ComplexityLevel? complexity}) {
    final q = query.trim().toLowerCase();
    final filtered = state.allBlueprints.where((bp) {
      if (complexity != null && bp.complexity != complexity) return false;
      if (q.isEmpty) return true;
      return bp.title.toLowerCase().contains(q) ||
          bp.subtitle.toLowerCase().contains(q) ||
          bp.category.toLowerCase().contains(q) ||
          bp.targetIndustries.any((i) => i.toLowerCase().contains(q));
    }).toList();

    emit(
      BlueprintsState(
        allBlueprints: state.allBlueprints,
        filteredBlueprints: filtered,
        complexityFilter: complexity,
        query: query,
      ),
    );
  }
}
