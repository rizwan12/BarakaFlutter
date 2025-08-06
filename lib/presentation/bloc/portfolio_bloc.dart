import 'dart:async';

import 'package:baraka/core/service/price_update_service.dart';
import 'package:baraka/data/models/portfolio.dart';
import 'package:baraka/domain/usecases/get_portfolio_usecase.dart';
import 'package:baraka/presentation/bloc/portfolio_events.dart';
import 'package:baraka/presentation/bloc/portfolio_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  final GetPortfolioUseCase getPortfolioUseCase;
  final PriceUpdateService priceUpdateService;
  StreamSubscription<Portfolio>? _priceUpdateSubscription;

  PortfolioBloc(this.getPortfolioUseCase, this.priceUpdateService) : super(PortfolioInitialState()) {
    on<LoadPortfolioEvent>(_onLoadPortfolio);
    on<UpdatePortfolioEvent>(_onUpdatePortfolio);
    on<StartLivePriceUpdatesEvent>(_onStartLivePriceUpdates);
    on<StopLivePriceUpdatesEvent>(_onStopLivePriceUpdates);
  }

  Future<void> _onLoadPortfolio(
    LoadPortfolioEvent event,
    Emitter<PortfolioState> emit,
  ) async {
    emit(PortfolioLoadingState());
    try {
      final portfolio = await getPortfolioUseCase();
      emit(PortfolioLoadedState(portfolio));
      add(StartLivePriceUpdatesEvent(portfolio));
    } catch (error) {
      emit(PortfolioErrorState(error.toString()));
    }
  }

  void _onUpdatePortfolio(
      UpdatePortfolioEvent event,
      Emitter<PortfolioState> emit,
      ) {
    if (state is PortfolioLoadedState) {
      emit(PortfolioLoadedState(event.portfolio));
    }
  }

  void _onStartLivePriceUpdates(
      StartLivePriceUpdatesEvent event,
      Emitter<PortfolioState> emit,
      ) {
    _priceUpdateSubscription?.cancel();

    priceUpdateService.startLivePriceUpdates(event.portfolio);
    _priceUpdateSubscription = priceUpdateService.portfolioStream.listen(
          (updatedPortfolio) {
        add(UpdatePortfolioEvent(updatedPortfolio));
      },
    );
  }

  void _onStopLivePriceUpdates(
      StopLivePriceUpdatesEvent event,
      Emitter<PortfolioState> emit,
      ) {
    _priceUpdateSubscription?.cancel();
    priceUpdateService.stopLivePriceUpdates();
  }

  @override
  Future<void> close() {
    _priceUpdateSubscription?.cancel();
    priceUpdateService.dispose();
    return super.close();
  }
}
