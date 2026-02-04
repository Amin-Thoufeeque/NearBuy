// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../core/network/dio_client.dart' as _i393;
import '../features/auth/bloc/auth_bloc.dart' as _i275;
import '../features/auth/service/auth_service.dart' as _i182;
import '../features/auth/service/auth_service_impl.dart' as _i1052;
import '../features/product/bloc/product_bloc.dart' as _i840;
import '../features/product/service/product_service.dart' as _i59;
import '../features/product/service/product_service_impl.dart' as _i303;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i393.DioClient>(() => _i393.DioClient());
    gh.lazySingleton<_i59.ProductService>(
      () => _i303.ProductServiceImplementation(gh<_i393.DioClient>()),
    );
    gh.lazySingleton<_i182.AuthService>(
      () => _i1052.AuthServiceImplementation(gh<_i393.DioClient>()),
    );
    gh.factory<_i275.AuthBloc>(() => _i275.AuthBloc(gh<_i182.AuthService>()));
    gh.factory<_i840.ProductBloc>(
      () => _i840.ProductBloc(gh<_i59.ProductService>()),
    );
    return this;
  }
}
