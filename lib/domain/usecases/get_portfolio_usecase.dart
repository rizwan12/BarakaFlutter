import 'package:baraka/data/models/portfolio.dart';
import 'package:baraka/domain/repositories/get_portfolio_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class GetPortfolioUseCase {
  final GetPortfolioRepository _getPortfolioRepository;

  GetPortfolioUseCase(this._getPortfolioRepository);

  Future<Portfolio> call() async {
    return await _getPortfolioRepository.getPortfolio();
  }
}