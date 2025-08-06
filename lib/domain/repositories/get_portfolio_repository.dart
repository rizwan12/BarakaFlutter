import 'package:baraka/data/models/portfolio.dart';

abstract class GetPortfolioRepository {
  Future<Portfolio> getPortfolio();
}