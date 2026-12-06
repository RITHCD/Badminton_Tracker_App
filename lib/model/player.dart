
class Player {
  final String id;
  String name;

  Player({
    required this.id,
    required String name,
  }) : name = name.trim() {
    if (this.name.isEmpty) {
      throw ArgumentError('Player name cannot be empty');
    }
  }
}
