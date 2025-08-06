class Balance {
  final double netValue;
  final double pnl;
  final double pnlPercentage;

  Balance({
    required this.netValue,
    required this.pnl,
    required this.pnlPercentage,
  });

  factory Balance.fromJson(Map<String, dynamic> json) {
    return Balance(
      netValue: (json['netValue'] as num).toDouble(),
      pnl: (json['pnl'] as num).toDouble(),
      pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
    );
  }
}
