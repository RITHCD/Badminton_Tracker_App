
import 'package:flutter_test/flutter_test.dart';
import 'package:badminton_tracker/model/match.dart';
import 'package:badminton_tracker/model/match_format.dart';
import 'package:badminton_tracker/service/player_service.dart';

void main() {

  // Test 1: Add a player
  test('adds a player', () {
    final service = PlayerService();

    service.addPlayer('Alex');

    expect(service.getPlayers().length, 1);
  });

  // Test 2: Reject an empty name
  test('does not accept an empty name', () {
    final service = PlayerService();

    expect(
      () => service.addPlayer('  '),
      throwsArgumentError,
    );
  });

  // Test 3: Reject duplicate names
  test('does not accept a duplicate name', () {
    final service = PlayerService();

    service.addPlayer('Alex');

    expect(
      () => service.addPlayer('alex'),
      throwsArgumentError,
    );
  });

  // Test 4: Cannot delete a player who has a match
  test('does not delete a player who has a match', () {
    final service = PlayerService();

    final playerA = service.addPlayer('Alex');
    final playerB = service.addPlayer('Dara');

    final match = Match(
      playerA: playerA,
      playerB: playerB,
      format: MatchFormat.oneGame,
    );

    expect(
      () => service.deletePlayer(playerA, [match]),
      throwsStateError,
    );
  });

  // Test 5: Delete a player successfully
  test('deletes a player without a match', () {
    final service = PlayerService();

    final player = service.addPlayer('Alex');

    service.deletePlayer(player, []);

    expect(service.getPlayers().length, 0);
  });
}
