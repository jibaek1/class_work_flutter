class User {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final Address? address;
  final String? phone;
  final String? website;
  final Company? company;

  User({
    this.id,
    this.name,
    this.username,
    this.email,
    this.address,
    this.phone,
    this.website,
    this.company,
  });

  User.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int?,
        name = json['name'] as String?,
        email = json['email'] as String?,
        username = json['username'] as String?,
        address = json['address'] != null
            ? Address.fromJson(json['address'] as Map<String, dynamic>)
            : null,
        phone = json['phone'] as String?,
        website = json['website'] as String?,
        company = json['company'] != null
            ? Company.fromJson(json['company'] as Map<String, dynamic>)
            : null;
}

class Address {
  final String? street;
  final String? suite;
  final String? city;
  final String? zipcode;
  final Geo? geo;

  Address({
    this.street,
    this.suite,
    this.city,
    this.zipcode,
    this.geo,
  });

  Address.fromJson(Map<String, dynamic> json)
      : street = json['street'] as String?,
        suite = json['suite'] as String?,
        city = json['city'] as String,
        zipcode = json['zipcode'] as String?,
        geo = json['geo'] != null
            ? Geo.fromJsom(json['geo'] as Map<String, dynamic>)
            : null;
}

class Geo {
  final String? lat;
  final String? lng;

  Geo({
    this.lat,
    this.lng,
  });

  Geo.fromJsom(Map<String, dynamic> json)
      : lat = json['lat'] as String?,
        lng = json['lng'] as String?;
}

class Company {
  final String? name;
  final String? catchPhrase;
  final String? bs;

  Company({
    this.name,
    this.catchPhrase,
    this.bs,
  });

  Company.fromJson(Map<String, dynamic> json)
      : name = json['name'] as String?,
        catchPhrase = json['catchPhrase'] as String?,
        bs = json['bs'] as String?;
}
