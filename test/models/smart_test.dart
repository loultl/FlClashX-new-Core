import 'package:fl_clash/models/smart.dart';
import 'package:test/test.dart';

void main() {
  test('parses Smart rank fields returned by Prizrak-Core', () {
    final weight = SmartWeight.fromJson({
      'Name': 'node-a',
      'Rank': '1',
      'Weight': 0.75,
    });

    expect(weight.name, 'node-a');
    expect(weight.rank, '1');
    expect(weight.weight, 0.75);
  });

  test('onlyMembers drops ranking entries the group no longer holds', () {
    const weights = [
      SmartWeight(name: 'node-a', rank: 'MostUsed', weight: 100),
      SmartWeight(name: 'node-b', rank: 'RarelyUsed', weight: 0),
      SmartWeight(name: 'stale-node', rank: '', weight: 0),
    ];

    final filtered = weights.onlyMembers({'node-a', 'node-b'});

    expect(filtered.map((weight) => weight.name), ['node-a', 'node-b']);
  });

  test('onlyMembers keeps the ranking when the group is unknown', () {
    const weights = [
      SmartWeight(name: 'node-a', rank: 'MostUsed', weight: 100),
    ];

    expect(weights.onlyMembers({}), weights);
  });
}
