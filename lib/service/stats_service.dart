import '../model/match.dart';
import '../model/player.dart';

class StatsService {
  // Get statistics for one player
  Map<String, num> getPlayerStats(Player player, List<Match> matches) {
    int wins = 0;
    int losses = 0;

    for (final match in matches) {
      // Ignore matches that are not finished
      if (!match.isFinished) {
        continue;
      }

      // Check if this player joined the match
      if (match.playerA.id == player.id || match.playerB.id == player.id) {
        // Check if this player won
        if (match.winner?.id == player.id) {
          wins++;
        } else {
          losses++;
        }
      }
    }

    int totalMatches = wins + losses;

    // Calculate win rate
    double winRate = 0;

    if (totalMatches > 0) {
      winRate = (wins / totalMatches) * 100;
    }

    return {'wins': wins, 'losses': losses, 'winRate': winRate};
  }
}
