import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/data/models/car.dart';
import 'package:flutter_application_1/domain/usecases/get_cars.dart';
import 'package:flutter_application_1/presentation/bloc/car_events.dart';
import 'package:flutter_application_1/presentation/bloc/car_state.dart';

class CarsBloc extends Bloc<CarEvents, CarState> {
  final GetCars getCars;
  CarsBloc({required this.getCars}) : super(CarsLoading()) {
    on<LoadCars>((event, emit) async {
      emit(CarsLoading());
      try {
        final cars = await getCars.call();
        emit(CarsLoaded(cars));
      } catch (e) {
        emit(CarsError(e.toString()));
      }
    });
  }
}
