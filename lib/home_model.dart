class Building {
  final int? id; // optional, comes from server
  final String buildingName;
  final String floorNumber;
  final List<Flat> flats;

  Building({
    this.id,
    required this.buildingName,
    required this.floorNumber,
    required this.flats,
  });

  // Convert JSON → Building object - for recieving or to show on ui
  factory Building.fromJson(Map<String, dynamic> json) {
    return Building(
      id: json['id'],
      buildingName: json['buildingName'],
      floorNumber: json['floorNumber'],
      flats: (json['flats'] as List)
          .map((flat) => Flat.fromJsonList(flat))
          .toList(),
    );
  }

  // Convert Building object → JSON - to send to api,backend
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "buildingName": buildingName,
      "floorNumber": floorNumber,
      "flats": flats.map((f) => f.toJsonList()).toList(),
    };
  }
}

class Flat {
  final List<Roomie> roomies;

  Flat({required this.roomies});

  // JSON → Flat
  factory Flat.fromJsonList(List<dynamic> jsonList) {
    return Flat(
      roomies: jsonList.map((roomie) => Roomie.fromJson(roomie)).toList(),
    );
  }

  // Flat → JSON
  List<Map<String, dynamic>> toJsonList() {
    return roomies.map((r) => r.toJson()).toList();
  }
}

class Roomie {
  final String roomie1;
  final String roomie2;

  Roomie({required this.roomie1, required this.roomie2});

  // JSON → Roomie
  factory Roomie.fromJson(Map<String, dynamic> json) {
    return Roomie(
      roomie1: json['roomie1'] ?? '',
      roomie2: json['roomie2'] ?? '',
    );
  }

  // Roomie → JSON
  Map<String, dynamic> toJson() {
    return {"roomie1": roomie1, "roomie2": roomie2};
  }
}
