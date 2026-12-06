
class Game {
  final int gameNumber;

  int scoreA;
  int scoreB;

  Game({
    required this.gameNumber,
    this.scoreA = 0,
    this.scoreB = 0,
  });

  // Check if the game is finished
  bool get isFinished {
    if (scoreA >= 30 || scoreB >= 30)
    //if player get 30 game finish
    {
      return true;
    }
    //atleast one player get 21 
    if ((scoreA >= 21 || scoreB >= 21) &&
    //and the score diffrent atleast 2
        (scoreA - scoreB).abs() >= 2) {
      return true;
    }

    return false;
  }

  // Get the winner
  int? get winner {
    if (!isFinished) {
      return null;
    }

    return scoreA > scoreB ? 1 : 2;
    //if A get more score than B return 1 else return 2
  }
}
