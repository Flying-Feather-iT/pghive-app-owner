import 'package:equatable/equatable.dart';

import 'package:pghive/features/units/domain/models/unit_model.dart';

class PropertyModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String address;
  final String type;
  final String? createdAt;
  final String? updatedAt;
  final OwnerModel? owner;
  final ManagerModel? manager;
  final List<UnitModel>? units;

  const PropertyModel({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.type,
    this.createdAt,
    this.updatedAt,
    this.owner,
    this.manager,
    this.units,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      type: json['type'] ?? 'pg',
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      owner: json['owner'] == null
          ? null
          : json['owner'] is Map<String, dynamic>
              ? OwnerModel.fromJson(json['owner'])
              : OwnerModel(id: json['owner'].toString(), firstName: ''),
      manager: json['manager'] == null
          ? null
          : json['manager'] is Map<String, dynamic>
              ? ManagerModel.fromJson(json['manager'])
              : ManagerModel(id: json['manager'].toString(), firstName: ''),
      units: json['units'] != null
          ? (json['units'] as List).map((u) => UnitModel.fromJson(u)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'address': address,
      'type': type,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
      if (owner != null) 'owner': owner?.toJson(),
      if (manager != null) 'manager': manager?.toJson(),
      if (units != null) 'units': units?.map((u) => u.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [id, name, description, address, type, owner, manager, units];
}

class OwnerModel extends Equatable {
  final String id;
  final String firstName;
  final String? lastName;
  final String? phone;

  const OwnerModel({
    required this.id,
    required this.firstName,
    this.lastName,
    this.phone,
  });

  factory OwnerModel.fromJson(Map<String, dynamic> json) {
    return OwnerModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'phone': phone,
  };

  @override
  List<Object?> get props => [id, firstName, lastName, phone];
}

class ManagerModel extends Equatable {
  final String id;
  final String firstName;
  final String? lastName;
  final String? phone;

  const ManagerModel({
    required this.id,
    required this.firstName,
    this.lastName,
    this.phone,
  });

  factory ManagerModel.fromJson(Map<String, dynamic> json) {
    return ManagerModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'phone': phone,
  };

  @override
  List<Object?> get props => [id, firstName, lastName, phone];
}

