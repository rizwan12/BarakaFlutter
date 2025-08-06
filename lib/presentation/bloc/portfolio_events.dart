import 'package:baraka/data/models/portfolio.dart';

abstract class PortfolioEvent {}

class LoadPortfolioEvent extends PortfolioEvent {}

class UpdatePortfolioEvent extends PortfolioEvent {
  final Portfolio portfolio;

  UpdatePortfolioEvent(this.portfolio);
}

class StartLivePriceUpdatesEvent extends PortfolioEvent {
  final Portfolio portfolio;

  StartLivePriceUpdatesEvent(this.portfolio);
}

class StopLivePriceUpdatesEvent extends PortfolioEvent {}
