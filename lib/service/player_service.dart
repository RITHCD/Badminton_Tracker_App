
import '../model/player.dart';
import '../model/match.dart';

class PlayerService {
  final List<Player> _players = [];
  int _nextId = 1;

  // Get all players
  List<Player> getPlayers() {
    return _players;
  }

  // Add a new player
  Player addPlayer(String name) {
    name = name.trim();

    if (name.isEmpty) {
      throw ArgumentError('Name cannot be empty.');
    }

    for (final player in _players) {
      if (player.name == name) {
        throw ArgumentError('Player already exists.');
      }
    }

    final player = Player(
      id: '$_nextId',
      name: name,
    );

    _nextId++;
    _players.add(player);

    return player;
  }

  // Delete a player
  void deletePlayer(Player player, List<Match> matches) {
    for (final match in matches) {
      if (match.playerA.id == player.id ||
          match.playerB.id == player.id) {
        throw StateError('Player has matches.');
      }
    }

    _players.removeWhere((item) => item.id == player.id);
  }
}
