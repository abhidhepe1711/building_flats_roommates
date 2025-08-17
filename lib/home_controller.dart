import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:replica/home_model.dart';
import 'package:replica/repository.dart';

class HomeController extends GetxController {
  final Repository repository = Repository();
  var buildingNameController = TextEditingController();
  var floorNumberController = TextEditingController();

  var flats = <List<List<TextEditingController>>>[
    [
      [TextEditingController(), TextEditingController()],
    ],
  ].obs;

  void addFlat() {
    flats.add([
      [],
    ]);
    update();
  }

  void addRoomieToFlat(int flatIndex) {
    flats[flatIndex].add([ TextEditingController()]);
    update();
  }

  Future<void> submitBuilding() async {
    final building = Building(
      buildingName: buildingNameController.text,
      floorNumber: floorNumberController.text,
      flats: flats.map((flat) {
        return Flat(
          roomies: flat.map((roomie) {
            return Roomie(roomie1: roomie[0].text, roomie2: roomie[1].text);
          }).toList(),
        );
      }).toList(),
    );

    final success = await repository.saveBuilding(building);

    if (success) {
      Get.snackbar("Success", "Building saved successfully!");
    } else {
      Get.snackbar("Error", "Failed to save building");
    }
  }

  Future<void> loadBuildings() async {
    final buildings = await repository.fetchBuilding();
    print("Fetched buildings: ${buildings.map((b) => b.toJson()).toList()}");
  }
}
