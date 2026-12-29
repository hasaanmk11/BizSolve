import '../../../shared/models/tool_blueprint.dart';
import '../data/blueprints_part1.dart';
import '../data/blueprints_part2.dart';

class BlueprintRepository {
  BlueprintRepository()
      : _blueprints = List<ToolBlueprint>.unmodifiable([
          ...blueprintsPart1,
          ...blueprintsPart2,
        ]);

  final List<ToolBlueprint> _blueprints;

  List<ToolBlueprint> getAll() => _blueprints;

  ToolBlueprint? getById(String id) {
    for (final bp in _blueprints) {
      if (bp.id == id) return bp;
    }
    return null;
  }
}
