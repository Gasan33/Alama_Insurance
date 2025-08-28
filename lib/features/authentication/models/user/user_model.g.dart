// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as int,
      fullName: fields[1] as String,
      nationality: fields[2] as String,
      dateOfBirth: fields[3] as String,
      phone: fields[4] as String,
      email: fields[5] as String,
      password: fields[6] as String,
      nationalId: fields[7] as String,
      issuePlace: fields[8] as String,
      issueDate: fields[9] as String,
      expiryDate: fields[10] as String,
      city: fields[11] as String,
      state: fields[12] as String,
      area: fields[13] as String,
      street: fields[14] as String,
      buildingNumber: fields[15] as String,
      residenceType: fields[16] as String,
      profession: fields[17] as String,
      jobTitle: fields[18] as String,
      yearsOfExperience: fields[19] as int,
      employerName: fields[20] as String,
      employerAddress: fields[21] as String,
      employerPhone: fields[22] as String,
      employerEmail: fields[23] as String,
      financialActivityType: fields[24] as String,
      sourceOfFunds: fields[25] as String,
      expectedAnnualPremiumAmount: fields[26] as double,
      isInsuranceBeneficiary: fields[27] as bool,
      hasFirstDegreeRelativeGovJob: fields[28] as bool,
      selectPosition: fields[29] as String,
      customerCode: fields[30] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(31)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fullName)
      ..writeByte(2)
      ..write(obj.nationality)
      ..writeByte(3)
      ..write(obj.dateOfBirth)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.password)
      ..writeByte(7)
      ..write(obj.nationalId)
      ..writeByte(8)
      ..write(obj.issuePlace)
      ..writeByte(9)
      ..write(obj.issueDate)
      ..writeByte(10)
      ..write(obj.expiryDate)
      ..writeByte(11)
      ..write(obj.city)
      ..writeByte(12)
      ..write(obj.state)
      ..writeByte(13)
      ..write(obj.area)
      ..writeByte(14)
      ..write(obj.street)
      ..writeByte(15)
      ..write(obj.buildingNumber)
      ..writeByte(16)
      ..write(obj.residenceType)
      ..writeByte(17)
      ..write(obj.profession)
      ..writeByte(18)
      ..write(obj.jobTitle)
      ..writeByte(19)
      ..write(obj.yearsOfExperience)
      ..writeByte(20)
      ..write(obj.employerName)
      ..writeByte(21)
      ..write(obj.employerAddress)
      ..writeByte(22)
      ..write(obj.employerPhone)
      ..writeByte(23)
      ..write(obj.employerEmail)
      ..writeByte(24)
      ..write(obj.financialActivityType)
      ..writeByte(25)
      ..write(obj.sourceOfFunds)
      ..writeByte(26)
      ..write(obj.expectedAnnualPremiumAmount)
      ..writeByte(27)
      ..write(obj.isInsuranceBeneficiary)
      ..writeByte(28)
      ..write(obj.hasFirstDegreeRelativeGovJob)
      ..writeByte(29)
      ..write(obj.selectPosition)
      ..writeByte(30)
      ..write(obj.customerCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
