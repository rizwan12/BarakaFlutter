import 'package:baraka/data/models/balance.dart';
import 'package:baraka/data/models/position.dart';

class Portfolio {
  final Balance balance;
  final List<Position> positions;

  Portfolio({
    required this.balance,
    required this.positions,
  });

  Portfolio copyWith({
    Balance? balance,
    List<Position>? positions,
  }) {
    return Portfolio(
      balance: balance ?? this.balance,
      positions: positions ?? this.positions,
    );
  }

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    final portfolioMap = json["portfolio"];
    return Portfolio(
      balance: Balance.fromJson(portfolioMap['balance']),
      positions: (portfolioMap['positions'] as List)
          .map((e) => Position.fromJson(e))
          .toList(),
    );
  }

  Portfolio updateBalance() {
    final totalMarketValue = positions.fold(0.0, (sum, position) => sum + position.marketValue);
    final totalPnl = positions.fold(0.0, (sum, position) => sum + position.pnl);
    final totalCost = positions.fold(0.0, (sum, position) => sum + position.cost);
    final totalPnlPercentage = totalCost != 0 ? (totalPnl * 100) / totalCost : 0.0;

    final updatedBalance = Balance(
      netValue: totalMarketValue,
      pnl: totalPnl,
      pnlPercentage: totalPnlPercentage,
    );

    return copyWith(balance: updatedBalance);
  }
}
