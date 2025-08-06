import 'dart:async';
import 'dart:math';
import 'package:baraka/data/models/portfolio.dart';
import 'package:injectable/injectable.dart';

@singleton
class PriceUpdateService {
  Timer? _timer;
  final StreamController<Portfolio> _portfolioController =
  StreamController<Portfolio>.broadcast();

  Portfolio? _currentPortfolio;
  final Random _random = Random();

  Stream<Portfolio> get portfolioStream => _portfolioController.stream;

  void startLivePriceUpdates(Portfolio initialPortfolio) {
    _currentPortfolio = initialPortfolio;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentPortfolio != null) {
        final updatedPortfolio = _updatePortfolioPrices(_currentPortfolio!);
        _currentPortfolio = updatedPortfolio;
        _portfolioController.add(updatedPortfolio);
      }
    });
  }

  void stopLivePriceUpdates() {
    _timer?.cancel();
    _timer = null;
  }

  Portfolio _updatePortfolioPrices(Portfolio portfolio) {
    final updatedPositions = portfolio.positions.map((position) {
      // Generate a random price change of ±10% from the original price
      final originalPrice = position.instrument.lastTradedPrice;
      final tenPercent = originalPrice * 0.10;
      final addOrSubtract = _random.nextBool();
      final newPrice = addOrSubtract
          ? originalPrice + tenPercent
          : originalPrice - tenPercent;

      return position.updateWithNewPrice(newPrice);
    }).toList();

    return Portfolio(
      balance: portfolio.balance,
      positions: updatedPositions,
    ).updateBalance();
  }

  void dispose() {
    _timer?.cancel();
    _portfolioController.close();
  }
}
