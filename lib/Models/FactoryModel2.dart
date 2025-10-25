class Factorymodel{
  final String picture;
  final String name;
  final String location;
  Factorymodel({
    required this.name,
    required this.picture,
    required this.location,
  });

  factory Factorymodel.fromJson(Map<String,dynamic>json){
    return Factorymodel(
      name: json["name"]["first"],
      picture: json["picture"]["thumbnail"],
      location: json["location"]["state"],
    );

  }

}