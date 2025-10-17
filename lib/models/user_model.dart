import 'package:flutter_task_social_media/models/post_model.dart';

class User {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? maidenName;
  final int? age;
  final String? gender;
  final String? email;
  final String? phone;
  final String? username;
  final String? password;
  final String? birthDate;
  final String? image;
  final String? bloodGroup;
  final double? height;
  final double? weight;
  final String? eyeColor;
  final String? hairColor;
  final String? hairType;
  final String? ip;
  final Address? address;
  final String? macAddress;
  final String? university;
  final Bank? bank;
  final Company? company;
  final String? ein;
  final String? ssn;
  final String? userAgent;
  final Crypto? crypto;
  final String? role;

  // Backward compatibility fields
  String? get profileImageUrl => image;
  String? get backgroundImageUrl => 'assets/images/user_background.jpg';
  String? get name => firstName != null && lastName != null ? '$firstName $lastName' : username;
  int? get following => null; // API doesn't provide this
  int? get followers => null; // API doesn't provide this
  List<Post>? get posts => null; // API doesn't provide this
  List<Post>? get favorites => null; // API doesn't provide this

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.maidenName,
    this.age,
    this.gender,
    this.email,
    this.phone,
    this.username,
    this.password,
    this.birthDate,
    this.image,
    this.bloodGroup,
    this.height,
    this.weight,
    this.eyeColor,
    this.hairColor,
    this.hairType,
    this.ip,
    this.address,
    this.macAddress,
    this.university,
    this.bank,
    this.company,
    this.ein,
    this.ssn,
    this.userAgent,
    this.crypto,
    this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id'].toString()) ?? 0,
      firstName: json['firstName']?.toString(),
      lastName: json['lastName']?.toString(),
      maidenName: json['maidenName']?.toString(),
      age: json['age'] is int ? json['age'] as int : int.tryParse(json['age'].toString()),
      gender: json['gender']?.toString(),
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      username: json['username']?.toString(),
      password: json['password']?.toString(),
      birthDate: json['birthDate']?.toString(),
      image: json['image']?.toString(),
      bloodGroup: json['bloodGroup']?.toString(),
      height: json['height'] is double ? json['height'] as double : double.tryParse(json['height'].toString()),
      weight: json['weight'] is double ? json['weight'] as double : double.tryParse(json['weight'].toString()),
      eyeColor: json['eyeColor']?.toString(),
      hairColor: json['hair']['color']?.toString(),
      hairType: json['hair']['type']?.toString(),
      ip: json['ip']?.toString(),
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
      macAddress: json['macAddress']?.toString(),
      university: json['university']?.toString(),
      bank: json['bank'] != null ? Bank.fromJson(json['bank']) : null,
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      ein: json['ein']?.toString(),
      ssn: json['ssn']?.toString(),
      userAgent: json['userAgent']?.toString(),
      crypto: json['crypto'] != null ? Crypto.fromJson(json['crypto']) : null,
      role: json['role']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'maidenName': maidenName,
      'age': age,
      'gender': gender,
      'email': email,
      'phone': phone,
      'username': username,
      'password': password,
      'birthDate': birthDate,
      'image': image,
      'bloodGroup': bloodGroup,
      'height': height,
      'weight': weight,
      'eyeColor': eyeColor,
      'hair': {
        'color': hairColor,
        'type': hairType,
      },
      'ip': ip,
      'address': address?.toJson(),
      'macAddress': macAddress,
      'university': university,
      'bank': bank?.toJson(),
      'company': company?.toJson(),
      'ein': ein,
      'ssn': ssn,
      'userAgent': userAgent,
      'crypto': crypto?.toJson(),
      'role': role,
    };
  }
}

class Address {
  final String? address;
  final String? city;
  final String? state;
  final String? stateCode;
  final String? postalCode;
  final Coordinates? coordinates;
  final String? country;

  Address({
    this.address,
    this.city,
    this.state,
    this.stateCode,
    this.postalCode,
    this.coordinates,
    this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      state: json['state']?.toString(),
      stateCode: json['stateCode']?.toString(),
      postalCode: json['postalCode']?.toString(),
      coordinates: json['coordinates'] != null ? Coordinates.fromJson(json['coordinates']) : null,
      country: json['country']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'city': city,
      'state': state,
      'stateCode': stateCode,
      'postalCode': postalCode,
      'coordinates': coordinates?.toJson(),
      'country': country,
    };
  }
}

class Coordinates {
  final double? lat;
  final double? lng;

  Coordinates({this.lat, this.lng});

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    return Coordinates(
      lat: json['lat'] is double ? json['lat'] as double : double.tryParse(json['lat'].toString()),
      lng: json['lng'] is double ? json['lng'] as double : double.tryParse(json['lng'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }
}

class Bank {
  final String? cardExpire;
  final String? cardNumber;
  final String? cardType;
  final String? currency;
  final String? iban;

  Bank({
    this.cardExpire,
    this.cardNumber,
    this.cardType,
    this.currency,
    this.iban,
  });

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(
      cardExpire: json['cardExpire']?.toString(),
      cardNumber: json['cardNumber']?.toString(),
      cardType: json['cardType']?.toString(),
      currency: json['currency']?.toString(),
      iban: json['iban']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cardExpire': cardExpire,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'currency': currency,
      'iban': iban,
    };
  }
}

class Company {
  final String? department;
  final String? name;
  final String? title;
  final Address? address;

  Company({
    this.department,
    this.name,
    this.title,
    this.address,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      department: json['department']?.toString(),
      name: json['name']?.toString(),
      title: json['title']?.toString(),
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'department': department,
      'name': name,
      'title': title,
      'address': address?.toJson(),
    };
  }
}

class Crypto {
  final String? coin;
  final String? wallet;
  final String? network;

  Crypto({
    this.coin,
    this.wallet,
    this.network,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      coin: json['coin']?.toString(),
      wallet: json['wallet']?.toString(),
      network: json['network']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coin': coin,
      'wallet': wallet,
      'network': network,
    };
  }
}
