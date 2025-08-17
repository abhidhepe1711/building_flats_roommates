import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:replica/home_controller.dart';

class HomePage extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Building App")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GetBuilder<HomeController>(
          builder: (controller) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Enter building name"),
                  TextField(controller: controller.buildingNameController),
                  SizedBox(height: 10),
                  Text("Enter floor number"),
                  TextField(controller: controller.floorNumberController),

                  SizedBox(height: 20),

                  // Flats
                  Column(
                    children: List.generate(controller.flats.length, (
                      flatIndex,
                    ) {
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        color: Colors.blue[300],
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Flat ${flatIndex + 1}"),
                            Container(
                              color: Colors.amber[200],
                              padding: EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Roomies",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Divider(),
                                  // Roomies
                                  Column(
                                    children: List.generate(
                                      controller.flats[flatIndex].length,
                                      (roomieIndex) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 5,
                                        ),
                                        child: TextField(
                                          // controller: controller.flats[flatIndex][roomieIndex],
                                          decoration: InputDecoration(
                                            labelText: "Roomie name",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () =>
                                        controller.addRoomieToFlat(flatIndex),
                                    child: Text("Add Roomie"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),

                  ElevatedButton(
                    onPressed: controller.addFlat,
                    child: Text("Add Flat"),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () async {
                      await controller.submitBuilding();
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
