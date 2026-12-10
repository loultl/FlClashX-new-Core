import 'package:flutter/foundation.dart';

@immutable
class SmartWeight {
  const SmartWeight({
    required this.name,
    required this.rank,
    required this.weight,
  });

  final String name;
  final String rank;
  final double weight;

  factory SmartWeight.fromJson(Map<String, Object?> json) {
    final name = json['name'] ?? json['Name'];
    final rank = json['rank'] ?? json['Rank'];
    final weight = json['weight'] ?? json['Weight'];
    return SmartWeight(
      name: name as String,
      rank: rank as String,
      weight: (weight as num).toDouble(),
    );
  }
}

extension SmartWeightsExt on Iterable<SmartWeight> {
  /// The core caches a group's ranking for a while, so after a subscription or
  /// filter change it can still name nodes the group no longer holds. Keep the
  /// ranking to the group's members; an empty [memberNames] means the group is
  /// not available yet, and the ranking is left alone.
  List<SmartWeight> onlyMembers(Set<String> memberNames) {
    if (memberNames.isEmpty) {
      return toList(growable: false);
    }
    return where(
      (weight) => memberNames.contains(weight.name),
    ).toList(growable: false);
  }
}
