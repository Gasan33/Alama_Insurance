class ClaimCarModel {
  final String claimId;
  final String carModel;
  final String plateNumber;
  final String status;
  final String location;
  final DateTime dateTime;

  ClaimCarModel({
    required this.claimId,
    required this.carModel,
    required this.plateNumber,
    required this.status,
    required this.location,
    required this.dateTime,
  });

  factory ClaimCarModel.fromJson(Map<String, dynamic> json) {
    return ClaimCarModel(
      claimId: json['claim_id'] ?? '',
      carModel: json['car_model'] ?? '',
      plateNumber: json['plate_number'] ?? '',
      status: json['status'] ?? '',
      location: json['location'] ?? '',
      dateTime: DateTime.tryParse(json['date_time'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'claim_id': claimId,
      'car_model': carModel,
      'plate_number': plateNumber,
      'status': status,
      'location': location,
      'date_time': dateTime.toIso8601String(),
    };
  }
}
