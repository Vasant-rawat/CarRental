import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/data/datasource/firebase_car_data_source.dart';
import 'package:flutter_application_1/data/repositories/car_repository_Impl.dart';
import 'package:flutter_application_1/domain/repositories/car_repository.dart';
import 'package:flutter_application_1/domain/usecases/get_cars.dart';
import 'package:flutter_application_1/presentation/bloc/cars_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void initInjection() {
  try {
    getIt.registerLazySingleton(() => FirebaseFirestore.instance);
    getIt.registerLazySingleton<FirebaseCarDataSource>(
      () => FirebaseCarDataSource(firestore: getIt<FirebaseFirestore>()),
    );
    getIt.registerLazySingleton<CarRepository>(
      () => CarRepositoryImpl(getIt<FirebaseCarDataSource>()),
    );
    getIt.registerLazySingleton<GetCars>(() => GetCars(getIt<CarRepository>()));
    getIt.registerFactory(() => CarsBloc(getCars: getIt<GetCars>()));
  } catch (e) {
    throw e;
  }
}
