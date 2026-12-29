import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/models/industry.dart';
import '../../industries/domain/industry_repository.dart';

class DashboardState extends Equatable {
  const DashboardState({
    required this.stats,
    required this.industries,
    this.isLoaded = true,
  });

  final ResearchStats stats;
  final List<Industry> industries;
  final bool isLoaded;

  @override
  List<Object?> get props => [stats.problemCount, stats.industryCount, isLoaded];
}

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this._repository)
      : super(
          DashboardState(
            stats: _repository.computeStats(),
            industries: _repository.getAll(),
          ),
        );

  final IndustryRepository _repository;

  void refresh() {
    emit(
      DashboardState(
        stats: _repository.computeStats(),
        industries: _repository.getAll(),
      ),
    );
  }
}
