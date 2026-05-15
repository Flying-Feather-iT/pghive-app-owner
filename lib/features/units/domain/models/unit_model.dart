import 'package:equatable/equatable.dart';

class UnitModel extends Equatable {
  final String id;
  final String unitNumber;
  final String type;
  final double rent;
  final double deposit;
  final String description;
  final bool isOccupied;
  final String? propertyId;
  final String? createdAt;
  final String? updatedAt;
  final dynamic tenant; // Can be a TenantModel later

  const UnitModel({
    required this.id,
    required this.unitNumber,
    required this.type,
    required this.rent,
    required this.deposit,
    required this.description,
    required this.isOccupied,
    this.propertyId,
    this.createdAt,
    this.updatedAt,
    this.tenant,
  });

  factory UnitModel.fromJson(Map<String, dynamic> json) {
    return UnitModel(
      id: json['id'] ?? '',
      unitNumber: json['unitNumber'] ?? '',
      type: json['type'] ?? 'room',
      rent: (json['rent'] as num?)?.toDouble() ?? 0.0,
      deposit: (json['deposit'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      isOccupied: json['isOccupied'] ?? false,
      propertyId: json['property'] is String ? json['property'] : (json['property'] as Map<String, dynamic>?)?['id'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      tenant: json['tenant'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'unitNumber': unitNumber,
      'type': type,
      'rent': rent,
      'deposit': deposit,
      'description': description,
      'isOccupied': isOccupied,
      if (propertyId != null) 'property': propertyId,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
      if (tenant != null) 'tenant': tenant,
    };
  }

  @override
  List<Object?> get props => [
        id,
        unitNumber,
        type,
        rent,
        deposit,
        description,
        isOccupied,
        propertyId,
        tenant,
      ];
}
