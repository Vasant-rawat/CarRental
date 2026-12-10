import 'package:flutter_application_1/data/models/car.dart';
import 'package:flutter_application_1/presentation/widgets/car_card.dart';
import 'package:material_ui/material_ui.dart';
class CarListScreen extends StatelessWidget {
  final  List <Car> cars = [
    Car(model: 'Fortuner Gr ', distance: 870, fuelCapacity: 50, pricePerHour: 45),
    Car(model: 'Fortuner Gr ', distance: 870, fuelCapacity: 50, pricePerHour: 45),
    Car(model: 'Fortuner Gr ', distance: 870, fuelCapacity: 50, pricePerHour: 45)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title: Text("Choose Youre Car"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(itemCount:cars.length,
        itemBuilder: (context,index){
        return CarCard(car: cars[index]);
        },
      ),
    );
  }
}