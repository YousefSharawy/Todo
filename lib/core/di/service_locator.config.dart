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
import 'package:todo/feature/auth/data/repository/auth_impl_local_repository.dart'
    as _i672;
import 'package:todo/feature/auth/data/repository/auth_impl_remote_repository.dart'
    as _i818;
import 'package:todo/feature/auth/data/sources/local/auth_local_data_source.dart'
    as _i322;
import 'package:todo/feature/auth/data/sources/local/auth_local_impl_data_source.dart'
    as _i757;
import 'package:todo/feature/auth/data/sources/remote/auth_remote_data_source.dart'
    as _i160;
import 'package:todo/feature/auth/data/sources/remote/auth_remote_impl_data_source.dart'
    as _i65;
import 'package:todo/feature/auth/domain/repository/auth_local_repository.dart'
    as _i374;
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart'
    as _i1059;
import 'package:todo/feature/auth/domain/use_cases/google_sign_in.dart'
    as _i273;
import 'package:todo/feature/auth/domain/use_cases/login.dart' as _i217;
import 'package:todo/feature/auth/domain/use_cases/logout.dart' as _i936;
import 'package:todo/feature/auth/domain/use_cases/register.dart' as _i87;
import 'package:todo/feature/auth/domain/use_cases/request_OTP.dart' as _i59;
import 'package:todo/feature/auth/domain/use_cases/stay_logged_in.dart'
    as _i643;
import 'package:todo/feature/auth/domain/use_cases/update_user.dart' as _i1064;
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart' as _i472;
import 'package:todo/feature/quotes/data/repository/quote_impl_local_repository.dart'
    as _i731;
import 'package:todo/feature/quotes/data/sources/local/quote_impl_local_data_source.dart'
    as _i563;
import 'package:todo/feature/quotes/data/sources/local/quote_lcoal_data_source.dart'
    as _i668;
import 'package:todo/feature/quotes/domain/repositories/quote_local_repository.dart'
    as _i602;
import 'package:todo/feature/quotes/domain/use_cases/display_random_quote.dart'
    as _i828;
import 'package:todo/feature/quotes/representation/cubit/quote_cubit.dart'
    as _i623;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i668.QuoteLcoalDataSource>(
      () => _i563.QuoteImplLocalDataSource(),
    );
    gh.lazySingleton<_i602.QuoteLocalRepository>(
      () => _i731.QuoteImplLocalRepository(gh<_i668.QuoteLcoalDataSource>()),
    );
    gh.singleton<_i322.AuthLocalDataSource>(
      () => _i757.AuthLocalImplDataSource(),
    );
    gh.singleton<_i160.AuthRemoteDataSource>(
      () => _i65.AuthRemoteImplDataSource(),
    );
    gh.singleton<_i374.AuthLocalRepository>(
      () => _i672.AuthImplLocalRepository(gh<_i322.AuthLocalDataSource>()),
    );
    gh.singleton<_i643.StayLoggedIn>(
      () => _i643.StayLoggedIn(gh<_i374.AuthLocalRepository>()),
    );
    gh.lazySingleton<_i828.DisplayRandomQuote>(
      () => _i828.DisplayRandomQuote(gh<_i602.QuoteLocalRepository>()),
    );
    gh.lazySingleton<_i623.QuoteCubit>(
      () => _i623.QuoteCubit(gh<_i828.DisplayRandomQuote>()),
    );
    gh.singleton<_i1059.AuthRemoteRepository>(
      () => _i818.AuthImplRemoteRepository(gh<_i160.AuthRemoteDataSource>()),
    );
    gh.singleton<_i273.GoogleSignIn>(
      () => _i273.GoogleSignIn(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i217.Login>(
      () => _i217.Login(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i936.Logout>(
      () => _i936.Logout(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i87.Register>(
      () => _i87.Register(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i59.RequestOtp>(
      () => _i59.RequestOtp(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i1064.UpdateUser>(
      () => _i1064.UpdateUser(gh<_i1059.AuthRemoteRepository>()),
    );
    gh.singleton<_i472.AuthCubit>(
      () => _i472.AuthCubit(
        gh<_i217.Login>(),
        gh<_i87.Register>(),
        gh<_i936.Logout>(),
        gh<_i643.StayLoggedIn>(),
        gh<_i273.GoogleSignIn>(),
        gh<_i59.RequestOtp>(),
        gh<_i1064.UpdateUser>(),
      ),
    );
    return this;
  }
}
