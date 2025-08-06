import 'instrument.dart';

class Position {
  final Instrument instrument;
  final double quantity;
  final double averagePrice;
  final double cost;
  final double marketValue;
  final double pnl;
  final double pnlPercentage;

  Position({
    required this.instrument,
    required this.quantity,
    required this.averagePrice,
    required this.cost,
    required this.marketValue,
    required this.pnl,
    required this.pnlPercentage,
  });

  Position copyWith({
    Instrument? instrument,
    double? quantity,
    double? averagePrice,
    double? cost,
    double? marketValue,
    double? pnl,
    double? pnlPercentage,
  }) {
    return Position(
      instrument: instrument ?? this.instrument,
      quantity: quantity ?? this.quantity,
      averagePrice: averagePrice ?? this.averagePrice,
      cost: cost ?? this.cost,
      marketValue: marketValue ?? this.marketValue,
      pnl: pnl ?? this.pnl,
      pnlPercentage: pnlPercentage ?? this.pnlPercentage,
    );
  }

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      instrument: Instrument.fromJson(json['instrument']),
      quantity: (json['quantity'] as num).toDouble(),
      averagePrice: (json['averagePrice'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
      marketValue: (json['marketValue'] as num).toDouble(),
      pnl: (json['pnl'] as num).toDouble(),
      pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
    );
  }

  Position updateWithNewPrice(double newPrice) {
    final newMarketValue = quantity * newPrice;
    final newPnl = newMarketValue - cost;
    final newPnlPercentage = cost != 0 ? (newPnl * 100) / cost : 0.0;

    return copyWith(
      instrument: instrument.copyWith(lastTradedPrice: newPrice),
      marketValue: newMarketValue,
      pnl: newPnl,
      pnlPercentage: newPnlPercentage,
    );
  }
}
