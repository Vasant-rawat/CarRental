// ignore_for_file: empty_constructor_bodies

import 'package:flutter_application_1/data/datasource/firebase_car_data_source.dart';
import 'package:flutter_application_1/data/models/car.dart';
import 'package:flutter_application_1/domain/repositories/car_repository.dart';

class CarRepositoryImpl implements CarRepository {
  final FirebaseCarDataSource datasource;
  CarRepositoryImpl(this.datasource);
  @override
  Future<List<Car>> fetchCars() {
    return datasource.getCars();
  }
}
