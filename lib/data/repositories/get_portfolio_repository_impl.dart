import 'package:baraka/data/datasource/get_portfolio_remote_data_source.dart';
import 'package:baraka/data/models/portfolio.dart';
import 'package:baraka/domain/repositories/get_portfolio_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: GetPortfolioRepository)
class GetPortfolioRepositoryImpl implements GetPortfolioRepository {
  final GetPortfolioRemoteDataSource _remoteDataSource;

  GetPortfolioRepositoryImpl(this._remoteDataSource);

  @override
  Future<Portfolio> getPortfolio() async {
    try {
      final portfolio = await _remoteDataSource.getPortfolio();
      return portfolio;
    } catch (e) {
      throw Exception('Failed to fetch portfolio: $e');
    }
  }
}