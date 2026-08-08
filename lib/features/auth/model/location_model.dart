class Country {
  final String name;
  final String isoCode;

  Country({required this.name, required this.isoCode});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
        name: json["name"],
        isoCode: json["isoCode"],
    );
  }
}


class StateModel {
  final String name;
  final String isoCode;

  StateModel({required this.name, required this.isoCode});

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      name: json["name"],
      isoCode: json["isoCode"],
    );
  }
}



class City {
  final String name;

  City({required this.name});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(name: json["name"]);
  }
}