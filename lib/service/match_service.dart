
import '../model/game.dart';
import '../model/match.dart';
import '../model/match_format.dart';
import '../model/player.dart';

class MatchService {
  final List<Match> _matches = [];

  // Get all matches
  List<Match> getMatches() {
    return List.unmodifiable(_matches);//return a list that cannot be modified
  }

  // Start a new match
  Match startMatch(
    List<Player> players,
    Player playerA,
    Player playerB,
    MatchFormat format,
  ) {
    if (players.length < 2) {
      throw StateError('Add at least two players first.');
    }

    if (playerA.id == playerB.id) {
      throw ArgumentError('Choose two different players.');
    }
    //create new match obj
    final match = Match(
      playerA: playerA,
      playerB: playerB,
      format: format,
    );

    _matches.add(match);
    return match;
  }

  // Add one point to a player
  void addPoint(Match match, Player player) {
    if (match.isFinished) {
      throw StateError('Match is already finished.');
    }

    if (player.id == match.playerA.id) {
      match.currentGame.scoreA++;
    } else if (player.id == match.playerB.id) {
      match.currentGame.scoreB++;
    } 

    if (!match.currentGame.isFinished) {
      return;
    }
//check who wom
    if (match.gamesWonByA >= match.format.gamesToWin) {
      match.isFinished = true;
      match.winner = match.playerA;
    
    } else if (match.gamesWonByB >= match.format.gamesToWin) {
      match.isFinished = true;
      match.winner = match.playerB;
    
    }
    //if match is not finished add new game to match
    else {
      match.games.add(
        Game(gameNumber: match.games.length + 1),
      );
    }
  }

  // Get finished matches only
  List<Match> getMatchHistory() {
    final history = _matches
        .where((match) => match.isFinished)
        .toList();

    history.sort((a, b) => b.date.compareTo(a.date));

    return history;
  }
}
