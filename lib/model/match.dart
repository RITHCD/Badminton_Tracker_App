
import 'game.dart';
import 'match_format.dart';
import 'player.dart';

class Match {
  final Player playerA;
  final Player playerB;
  final MatchFormat format;

  final DateTime date;
  final List<Game> games;

  bool isFinished;
  Player? winner;

  Match({
    required this.playerA,
    required this.playerB,
    required this.format,
    DateTime? date,
  })  : date = date ?? DateTime.now(),
        games = [Game(gameNumber: 1)],
        isFinished = false;

  // Get the current game
  Game get currentGame => games.last;

  // Count games won by Player A
  int get gamesWonByA {
    return games.where((game) => game.winner == 1).length;
  }

  // Count games won by Player B
  int get gamesWonByB {
    return games.where((game) => game.winner == 2).length;
  }

  // Get the final match score
  String get finalScore {
    return '$gamesWonByA - $gamesWonByB';
  }
}
