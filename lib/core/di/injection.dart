import 'package:barber_booking_app/core/routes/app_go_router.dart';
import 'package:barber_booking_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:barber_booking_app/features/auth/data/repo_impl/auth_repository_impl.dart';
import 'package:barber_booking_app/features/auth/domain/repository/auth_repository.dart';
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Firebase Auth
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  /// Firestore
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  /// Google Sign In
  sl.registerLazySingleton(() => GoogleSignIn.instance);

  /// Remote Data Source
  sl.registerLazySingleton(
    () => AuthRemoteDataSource(auth: sl(), firestore: sl(), googleSignIn: sl()),
  );

  /// Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  /// Bloc
  sl.registerFactory(() => AuthBloc(repository: sl()));

  /// Router
  sl.registerLazySingleton<GoRouter>(() => AppRouter.createRouter());
}
