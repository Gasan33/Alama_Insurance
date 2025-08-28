// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MenuResponseModelAdapter extends TypeAdapter<MenuResponseModel> {
  @override
  final int typeId = 7;

  @override
  MenuResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MenuResponseModel(
      code: fields[0] as int,
      message: fields[1] as String,
      data: fields[2] as MenuData,
    );
  }

  @override
  void write(BinaryWriter writer, MenuResponseModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.code)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MenuResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MenuDataAdapter extends TypeAdapter<MenuData> {
  @override
  final int typeId = 8;

  @override
  MenuData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MenuData(
      idTypes: (fields[0] as List).cast<IdType>(),
      moneySources: (fields[1] as List).cast<MoneySource>(),
      carMarks: (fields[2] as List).cast<CarMark>(),
      insuranceTypes: (fields[3] as List).cast<InsuranceType>(),
      purposeOfUse: (fields[4] as List).cast<PurposeOfUse>(),
    );
  }

  @override
  void write(BinaryWriter writer, MenuData obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.idTypes)
      ..writeByte(1)
      ..write(obj.moneySources)
      ..writeByte(2)
      ..write(obj.carMarks)
      ..writeByte(3)
      ..write(obj.insuranceTypes)
      ..writeByte(4)
      ..write(obj.purposeOfUse);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MenuDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class IdTypeAdapter extends TypeAdapter<IdType> {
  @override
  final int typeId = 9;

  @override
  IdType read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IdType(
      id: fields[0] as int,
      nameAr: fields[1] as String,
      nameEn: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, IdType obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nameAr)
      ..writeByte(2)
      ..write(obj.nameEn);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IdTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MoneySourceAdapter extends TypeAdapter<MoneySource> {
  @override
  final int typeId = 10;

  @override
  MoneySource read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MoneySource(
      id: fields[0] as int,
      nameAr: fields[1] as String,
      nameEn: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MoneySource obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nameAr)
      ..writeByte(2)
      ..write(obj.nameEn);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MoneySourceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CarMarkAdapter extends TypeAdapter<CarMark> {
  @override
  final int typeId = 11;

  @override
  CarMark read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CarMark(
      id: fields[0] as int,
      nameEn: fields[1] as String,
      nameAr: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CarMark obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nameEn)
      ..writeByte(2)
      ..write(obj.nameAr);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarMarkAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InsuranceTypeAdapter extends TypeAdapter<InsuranceType> {
  @override
  final int typeId = 12;

  @override
  InsuranceType read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InsuranceType(
      id: fields[0] as int,
      nameAr: fields[1] as String,
      nameEn: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, InsuranceType obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nameAr)
      ..writeByte(2)
      ..write(obj.nameEn);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InsuranceTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PurposeOfUseAdapter extends TypeAdapter<PurposeOfUse> {
  @override
  final int typeId = 13;

  @override
  PurposeOfUse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PurposeOfUse(
      id: fields[0] as int,
      nameAr: fields[1] as String,
      nameEn: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PurposeOfUse obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nameAr)
      ..writeByte(2)
      ..write(obj.nameEn);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PurposeOfUseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
