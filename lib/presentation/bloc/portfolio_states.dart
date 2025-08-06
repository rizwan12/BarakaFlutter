import 'package:baraka/data/models/portfolio.dart';

abstract class PortfolioState {}

class PortfolioInitialState extends PortfolioState {}

class PortfolioLoadingState extends PortfolioState {}

class PortfolioLoadedState extends PortfolioState {
  final Portfolio portfolio;

  PortfolioLoadedState(this.portfolio);
}

class PortfolioErrorState extends PortfolioState {
  final String message;

  PortfolioErrorState(this.message);
}
