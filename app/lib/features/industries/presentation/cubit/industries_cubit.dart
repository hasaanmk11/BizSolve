import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/models/industry.dart';
import '../../domain/industry_repository.dart';

class IndustriesState extends Equatable {
  const IndustriesState({
    required this.allIndustries,
    required this.filteredIndustries,
    this.query = '',
    this.selectedFocus = 'All',
    this.sortBy = 'default',
  });

  final List<Industry> allIndustries;
  final List<Industry> filteredIndustries;
  final String query;
  final String selectedFocus;
  final String sortBy;

  IndustriesState copyWith({
    List<Industry>? filteredIndustries,
    String? query,
    String? selectedFocus,
    String? sortBy,
  }) {
    return IndustriesState(
      allIndustries: allIndustries,
      filteredIndustries: filteredIndustries ?? this.filteredIndustries,
      query: query ?? this.query,
      selectedFocus: selectedFocus ?? this.selectedFocus,
      sortBy: sortBy ?? this.sortBy,
    );
  }

  @override
  List<Object?> get props =>
      [filteredIndustries, query, selectedFocus, sortBy];
}

class IndustriesCubit extends Cubit<IndustriesState> {
  IndustriesCubit(IndustryRepository repository)
      : super(
          IndustriesState(
            allIndustries: repository.getAll(),
            filteredIndustries: repository.getAll(),
          ),
        );

  void updateQuery(String query) {
    _apply(query: query, focus: state.selectedFocus, sortBy: state.sortBy);
  }

  void selectFocus(String focus) {
    _apply(query: state.query, focus: focus, sortBy: state.sortBy);
  }

  void updateSort(String sortBy) {
    _apply(query: state.query, focus: state.selectedFocus, sortBy: sortBy);
  }

  void reset() {
    _apply(query: '', focus: 'All', sortBy: 'default');
  }

  void _apply({
    required String query,
    required String focus,
    required String sortBy,
  }) {
    final normalized = query.trim().toLowerCase();
    final filtered = state.allIndustries.where((ind) {
      if (focus == 'B2B' &&
          !['it-software', 'manufacturing', 'logistics', 'marketing-agencies', 'banking-finance']
              .contains(ind.id)) {
        return false;
      }
      if (focus == 'Consumer' &&
          !['retail', 'hospitality', 'real-estate', 'healthcare', 'education']
              .contains(ind.id)) {
        return false;
      }
      if (focus == 'Regulated' &&
          !['healthcare', 'banking-finance', 'education', 'real-estate', 'manufacturing']
              .contains(ind.id)) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return ind.name.toLowerCase().contains(normalized) ||
          ind.tagline.toLowerCase().contains(normalized) ||
          ind.description.toLowerCase().contains(normalized) ||
          ind.keyThemes.any((t) => t.toLowerCase().contains(normalized));
    }).toList();

    if (sortBy == 'name') {
      filtered.sort((a, b) => a.name.compareTo(b.name));
    } else if (sortBy == 'critical') {
      filtered.sort((a, b) {
        final ac = a.allProblems.where((p) => p.priority.id == 'critical').length;
        final bc = b.allProblems.where((p) => p.priority.id == 'critical').length;
        return bc.compareTo(ac);
      });
    }

    emit(state.copyWith(
      filteredIndustries: filtered,
      query: query,
      selectedFocus: focus,
      sortBy: sortBy,
    ));
  }
}
