import 'package:di_practice/bloc/counter_bloc.dart';
import 'package:get_it/get_it.dart';


/// A service locator class for managing dependencies using `GetIt`.
///
/// This class provides a way to register and retrieve dependencies
/// throughout the application.
class DI {
  /// The `GetIt` instance used for dependency injection.
  static GetIt i = GetIt.I;

  /// Initializes the dependency injection container.
  ///
  /// This method registers various services and BLoCs as lazy singletons,
  /// meaning they will be created only when they are first accessed.
  static void init() {
    i.registerLazySingleton(() => CounterBloc());
    
  }
}