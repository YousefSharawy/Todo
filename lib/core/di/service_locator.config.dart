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
import 'package:todo/feature/quotes/presentation/cubit/quote_cubit.dart'
    as _i1027;
import 'package:todo/feature/tasks/data/repository/task_remote_impl_repository.dart'
    as _i88;
import 'package:todo/feature/tasks/data/source/remote/tasks_remote_data_source.dart'
    as _i211;
import 'package:todo/feature/tasks/data/source/remote/tasks_remote_impl_data_source.dart'
    as _i322;
import 'package:todo/feature/tasks/domain/repository/task_remote_repository.dart'
    as _i531;
import 'package:todo/feature/tasks/domain/use_cases/add_task.dart' as _i825;
import 'package:todo/feature/tasks/domain/use_cases/delete_task.dart' as _i884;
import 'package:todo/feature/tasks/domain/use_cases/get_all_tasks.dart'
    as _i580;
import 'package:todo/feature/tasks/domain/use_cases/get_incomplete_tasks.dart'
    as _i783;
import 'package:todo/feature/tasks/domain/use_cases/get_task_by_id.dart'
    as _i1007;
import 'package:todo/feature/tasks/domain/use_cases/get_tasks_by_data_status.dart'
    as _i291;
import 'package:todo/feature/tasks/domain/use_cases/get_tasks_stream.dart'
    as _i454;
import 'package:todo/feature/tasks/domain/use_cases/get_today_incomplete_tasks.dart'
    as _i163;
import 'package:todo/feature/tasks/domain/use_cases/update_task.dart' as _i16;
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart'
    as _i279;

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
    gh.factory<_i211.TasksRemoteDataSource>(
      () => _i322.TasksRemoteImplDataSource(),
    );
    gh.singleton<_i322.AuthLocalDataSource>(
      () => _i757.AuthLocalImplDataSource(),
    );
    gh.factory<_i531.TaskRemoteRepository>(
      () => _i88.TaskRemoteRepositoryImpl(gh<_i211.TasksRemoteDataSource>()),
    );
    gh.singleton<_i160.AuthRemoteDataSource>(
      () => _i65.AuthRemoteImplDataSource(),
    );
    gh.lazySingleton<_i602.QuoteLocalRepository>(
      () => _i731.QuoteImplLocalRepository(gh<_i668.QuoteLcoalDataSource>()),
    );
    gh.lazySingleton<_i828.DisplayRandomQuote>(
      () => _i828.DisplayRandomQuote(gh<_i602.QuoteLocalRepository>()),
    );
    gh.singleton<_i374.AuthLocalRepository>(
      () => _i672.AuthImplLocalRepository(gh<_i322.AuthLocalDataSource>()),
    );
    gh.factory<_i783.GetIncompleteTasks>(
      () => _i783.GetIncompleteTasks(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i291.GetTasksByDateAndStatus>(
      () => _i291.GetTasksByDateAndStatus(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i454.GetTasksStream>(
      () => _i454.GetTasksStream(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i163.GetTodayIncompleteTask>(
      () => _i163.GetTodayIncompleteTask(gh<_i531.TaskRemoteRepository>()),
    );
    gh.lazySingleton<_i1027.QuoteCubit>(
      () => _i1027.QuoteCubit(gh<_i828.DisplayRandomQuote>()),
    );
    gh.singleton<_i1059.AuthRemoteRepository>(
      () => _i818.AuthImplRemoteRepository(gh<_i160.AuthRemoteDataSource>()),
    );
    gh.factory<_i825.AddTask>(
      () => _i825.AddTask(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i884.DeleteTask>(
      () => _i884.DeleteTask(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i580.GetAllTasks>(
      () => _i580.GetAllTasks(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i1007.GetTaskById>(
      () => _i1007.GetTaskById(gh<_i531.TaskRemoteRepository>()),
    );
    gh.factory<_i16.UpdateTask>(
      () => _i16.UpdateTask(gh<_i531.TaskRemoteRepository>()),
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
    gh.singleton<_i643.StayLoggedIn>(
      () => _i643.StayLoggedIn(gh<_i374.AuthLocalRepository>()),
    );
    gh.factory<_i279.TasksCubit>(
      () => _i279.TasksCubit(
        getAllTasks: gh<_i580.GetAllTasks>(),
        getTasksStream: gh<_i454.GetTasksStream>(),
        addTask: gh<_i825.AddTask>(),
        updateTask: gh<_i16.UpdateTask>(),
        deleteTask: gh<_i884.DeleteTask>(),
        getTaskById: gh<_i1007.GetTaskById>(),
        getTodayIncompleteTasks: gh<_i163.GetTodayIncompleteTask>(),
        getIncompleteTasks: gh<_i783.GetIncompleteTasks>(),
        getTasksByDateAndStatus: gh<_i291.GetTasksByDateAndStatus>(),
      ),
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
