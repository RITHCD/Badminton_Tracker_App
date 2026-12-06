class MatchFormat {
  final String name;
  final int gamesToWin;//(how many game player need to win match)

  const MatchFormat({
    required this.name,
    required this.gamesToWin,
  });

  static const oneGame = MatchFormat(//can access to class without creating another obj
    name: 'One game',
    gamesToWin: 1,
  );

  static const bestOfThree = MatchFormat(
    name: 'Best of 3',
    gamesToWin: 2,
  );
}
