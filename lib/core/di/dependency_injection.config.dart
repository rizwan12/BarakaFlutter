// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasource/get_portfolio_remote_data_source.dart' as _i59;
import '../../data/repositories/get_portfolio_repository_impl.dart' as _i760;
import '../../domain/repositories/get_portfolio_repository.dart' as _i827;
import '../../domain/usecases/get_portfolio_usecase.dart' as _i347;
import '../../presentation/bloc/portfolio_bloc.dart' as _i439;
import '../service/price_update_service.dart' as _i437;
import 'dependency_injection.dart' as _i9;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.singleton<_i361.Dio>(() => registerModule.dio);
    gh.singleton<_i437.PriceUpdateService>(() => _i437.PriceUpdateService());
    gh.factory<_i59.GetPortfolioRemoteDataSource>(
        () => _i59.GetPortfolioRemoteDataSourceImpl(gh<_i361.Dio>()));
    gh.factory<_i827.GetPortfolioRepository>(() =>
        _i760.GetPortfolioRepositoryImpl(
            gh<_i59.GetPortfolioRemoteDataSource>()));
    gh.factory<_i347.GetPortfolioUseCase>(
        () => _i347.GetPortfolioUseCase(gh<_i827.GetPortfolioRepository>()));
    gh.factory<_i439.PortfolioBloc>(() => _i439.PortfolioBloc(
          gh<_i347.GetPortfolioUseCase>(),
          gh<_i437.PriceUpdateService>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i9.RegisterModule {}
