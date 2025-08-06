import 'package:baraka/data/models/portfolio.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract class GetPortfolioRemoteDataSource {
  Future<Portfolio> getPortfolio();
}

@Injectable(as: GetPortfolioRemoteDataSource)
class GetPortfolioRemoteDataSourceImpl implements GetPortfolioRemoteDataSource {
  final Dio dio;

  GetPortfolioRemoteDataSourceImpl(this.dio);

  @override
  Future<Portfolio> getPortfolio() async {
    try {
      final response = await dio.get('https://dummyjson.com/c/60b7-70a6-4ee3-bae8');
      return Portfolio.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch portfolio data: $e');
    }
  }
}

