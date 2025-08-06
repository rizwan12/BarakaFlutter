import 'package:baraka/core/di/dependency_injection.dart';
import 'package:baraka/presentation/bloc/portfolio_bloc.dart';
import 'package:baraka/presentation/bloc/portfolio_events.dart';
import 'package:baraka/presentation/bloc/portfolio_states.dart';
import 'package:baraka/presentation/widgets/change_language_widget.dart';
import 'package:baraka/presentation/widgets/portfolio_balance_widget.dart';
import 'package:baraka/presentation/widgets/portfolio_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => getIt<PortfolioBloc>()..add(LoadPortfolioEvent()),
        child: Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.portfolioTitle),
            backgroundColor: Colors.blue[900],
            foregroundColor: Colors.white,
            actions: const [
              ChangeLanguageWidget(),
            ],
          ),
          backgroundColor: Colors.grey[100],
          body: BlocBuilder<PortfolioBloc, PortfolioState>(
            builder: (context, state) {
              if (state is PortfolioLoadingState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is PortfolioLoadedState) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      PortfolioBalanceWidget(balance: state.portfolio.balance),
                      const SizedBox(height: 16),
                      PositionListWidget(positions: state.portfolio.positions),
                    ],
                  ),
                );
              } else if (state is PortfolioErrorState) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error: ${state.message}',
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ));
  }
}
