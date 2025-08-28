class DropDownModels {
  final List<CommonMenuItemModel> idTypes;
  final List<CommonMenuItemModel> moneySources;
  final List<CommonMenuItemModel> carMarks;
  final List<CommonMenuItemModel> insuranceTypes;
  final List<CommonMenuItemModel> purposeOfUse;

  DropDownModels({
    required this.idTypes,
    required this.moneySources,
    required this.carMarks,
    required this.insuranceTypes,
    required this.purposeOfUse,
  });

  static DropDownModels empty()=> DropDownModels(
    idTypes: [],
    moneySources: [],
    carMarks: [],
    insuranceTypes: [],
    purposeOfUse: [],
  );

  bool get isEmpty => idTypes.isEmpty && moneySources.isEmpty && carMarks.isEmpty && insuranceTypes.isEmpty && purposeOfUse.isEmpty;

  bool get isNotEmpty => !isEmpty;


  factory DropDownModels.fromJson(Map<String, dynamic> json) {
    return DropDownModels(
      idTypes: (json['idTypes'] as List).map((e) => CommonMenuItemModel.fromJson(e)).toList(),
      moneySources: (json['moneySources'] as List).map((e) => CommonMenuItemModel.fromJson(e)).toList(),
      carMarks: (json['carMarks'] as List).map((e) => CommonMenuItemModel.fromJson(e)).toList(),
      insuranceTypes: (json['insuranceTypes'] as List).map((e) => CommonMenuItemModel.fromJson(e)).toList(),
      purposeOfUse: (json['purposeOfUse'] as List).map((e) => CommonMenuItemModel.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idTypes': idTypes.map((e) => e.toJson()).toList(),
      'moneySources': moneySources.map((e) => e.toJson()).toList(),
      'carMarks': carMarks.map((e) => e.toJson()).toList(),
      'insuranceTypes': insuranceTypes.map((e) => e.toJson()).toList(),
      'purposeOfUse': purposeOfUse.map((e) => e.toJson()).toList(),
    };
  }
}

/// Generic model for all menu items
class CommonMenuItemModel {
  final int id;
  final String nameAr;
  final String? nameEn;

  CommonMenuItemModel({
    required this.id,
    required this.nameAr,
    this.nameEn,
  });

  factory CommonMenuItemModel.fromJson(Map<String, dynamic> json) {
    return CommonMenuItemModel(
      id: json['Id'],
      nameAr: json['NameAr'],
      nameEn: json['NameEn'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'NameAr': nameAr,
      'NameEn': nameEn,
    };
  }
}
