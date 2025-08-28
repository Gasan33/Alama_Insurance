import 'package:hive/hive.dart';

part 'menu_response_model.g.dart';

@HiveType(typeId: 7)
class MenuResponseModel extends HiveObject {
  @HiveField(0)
  final int code;

  @HiveField(1)
  final String message;

  @HiveField(2)
  final MenuData data;

  MenuResponseModel({
    required this.code,
    required this.message,
    required this.data,
  });

  factory MenuResponseModel.fromJson(Map<String, dynamic> json) {
    return MenuResponseModel(
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: MenuData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "data": data.toJson(),
  };
}

@HiveType(typeId: 8)
class MenuData extends HiveObject {
  @HiveField(0)
  final List<IdType> idTypes;

  @HiveField(1)
  final List<MoneySource> moneySources;

  @HiveField(2)
  final List<CarMark> carMarks;

  @HiveField(3)
  final List<InsuranceType> insuranceTypes;

  @HiveField(4)
  final List<PurposeOfUse> purposeOfUse;

  MenuData({
    required this.idTypes,
    required this.moneySources,
    required this.carMarks,
    required this.insuranceTypes,
    required this.purposeOfUse,
  });

  factory MenuData.fromJson(Map<String, dynamic> json) => MenuData(
    idTypes: (json['idTypes'] as List<dynamic>? ?? [])
        .map((e) => IdType.fromJson(e))
        .toList(),
    moneySources: (json['moneySources'] as List<dynamic>? ?? [])
        .map((e) => MoneySource.fromJson(e))
        .toList(),
    carMarks: (json['carMarks'] as List<dynamic>? ?? [])
        .map((e) => CarMark.fromJson(e))
        .toList(),
    insuranceTypes: (json['insuranceTypes'] as List<dynamic>? ?? [])
        .map((e) => InsuranceType.fromJson(e))
        .toList(),
    purposeOfUse: (json['purposeOfUse'] as List<dynamic>? ?? [])
        .map((e) => PurposeOfUse.fromJson(e))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    "idTypes": idTypes.map((e) => e.toJson()).toList(),
    "moneySources": moneySources.map((e) => e.toJson()).toList(),
    "carMarks": carMarks.map((e) => e.toJson()).toList(),
    "insuranceTypes": insuranceTypes.map((e) => e.toJson()).toList(),
    "purposeOfUse": purposeOfUse.map((e) => e.toJson()).toList(),
  };
}

@HiveType(typeId: 9)
class IdType extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nameAr;

  @HiveField(2)
  final String nameEn;

  IdType({required this.id, required this.nameAr, required this.nameEn});

  factory IdType.fromJson(Map<String, dynamic> json) => IdType(
    id: json['Id'] ?? 0,
    nameAr: json['NameAr'] ?? '',
    nameEn: json['NameEn'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "NameAr": nameAr,
    "NameEn": nameEn,
  };
}

@HiveType(typeId: 10)
class MoneySource extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nameAr;

  @HiveField(2)
  final String nameEn;

  MoneySource({required this.id, required this.nameAr, required this.nameEn});

  factory MoneySource.fromJson(Map<String, dynamic> json) => MoneySource(
    id: json['Id'] ?? 0,
    nameAr: json['NameAr'] ?? '',
    nameEn: json['NameEn'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "NameAr": nameAr,
    "NameEn": nameEn,
  };
}

@HiveType(typeId: 11)
class CarMark extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nameEn;

  @HiveField(2)
  final String nameAr;

  CarMark({required this.id, required this.nameEn, required this.nameAr});

  factory CarMark.fromJson(Map<String, dynamic> json) => CarMark(
    id: json['Id'] ?? 0,
    nameEn: json['NameEn'] ?? '',
    nameAr: json['NameAr'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "NameEn": nameEn,
    "NameAr": nameAr,
  };
}

@HiveType(typeId: 12)
class InsuranceType extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nameAr;

  @HiveField(2)
  final String? nameEn;

  InsuranceType({required this.id, required this.nameAr, this.nameEn});

  factory InsuranceType.fromJson(Map<String, dynamic> json) => InsuranceType(
    id: json['Id'] ?? 0,
    nameAr: json['NameAr'] ?? '',
    nameEn: json['NameEn'],
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "NameAr": nameAr,
    "NameEn": nameEn,
  };
}

@HiveType(typeId: 13)
class PurposeOfUse extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String nameAr;

  @HiveField(2)
  final String nameEn;

  PurposeOfUse({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory PurposeOfUse.fromJson(Map<String, dynamic> json) => PurposeOfUse(
    id: json['Id'] ?? 0,
    nameAr: json['NameAr'] ?? '',
    nameEn: json['NameEn'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Id": id,
    "NameAr": nameAr,
    "NameEn": nameEn,
  };
}
