import 'policy_actions.dart';

class PolicyCarModel {
  final String carName;
  final String carImage;
  final String plateNumber;
  final String certificateNumber;
  final String status;
  final DateTime validUntil;
  final String expiryText;
  final List<PolicyAction> actions;

  PolicyCarModel({
    required this.carName,
    required this.carImage,
    required this.plateNumber,
    required this.certificateNumber,
    required this.status,
    required this.validUntil,
    required this.expiryText,
    required this.actions,
  });

  /// From JSON
  factory PolicyCarModel.fromJson(Map<String, dynamic> json) {
    return PolicyCarModel(
      carName: json['carName'],
      carImage: json['carImage'],
      plateNumber: json['plateNumber'],
      certificateNumber: json['certificateNumber'],
      status: json['status'],
      validUntil: DateTime.parse(json['validUntil']),
      expiryText: json['expiryText'],
      actions: (json['actions'] as List)
          .map((item) => PolicyAction.fromJson(item))
          .toList(),
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'carName': carName,
      'carImage': carImage,
      'plateNumber': plateNumber,
      'certificateNumber': certificateNumber,
      'status': status,
      'validUntil': validUntil.toIso8601String(),
      'expiryText': expiryText,
      'actions': actions.map((action) => action.toJson()).toList(),
    };
  }
}


