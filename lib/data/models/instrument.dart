class Instrument {
  final String ticker;
  final String name;
  final String exchange;
  final String currency;
  final double lastTradedPrice;

  Instrument({
    required this.ticker,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.lastTradedPrice,
  });

  Instrument copyWith({
    String? ticker,
    String? name,
    String? exchange,
    String? currency,
    double? lastTradedPrice,
  }) {
    return Instrument(
      ticker: ticker ?? this.ticker,
      name: name ?? this.name,
      exchange: exchange ?? this.exchange,
      currency: currency ?? this.currency,
      lastTradedPrice: lastTradedPrice ?? this.lastTradedPrice,
    );
  }

  factory Instrument.fromJson(Map<String, dynamic> json) {
    return Instrument(
      ticker: json['ticker'],
      name: json['name'],
      exchange: json['exchange'],
      currency: json['currency'],
      lastTradedPrice: (json['lastTradedPrice'] as num).toDouble(),
    );
  }
}
