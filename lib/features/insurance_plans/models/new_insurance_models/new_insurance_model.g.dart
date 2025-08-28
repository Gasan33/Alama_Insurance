// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_insurance_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VehicleModelAdapter extends TypeAdapter<VehicleModel> {
  @override
  final int typeId = 1;

  @override
  VehicleModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VehicleModel(
      brand: fields[0] as String?,
      model: fields[1] as String?,
      manufacturingYear: fields[2] as int?,
      seatCount: fields[3] as int?,
      passengerCapacity: fields[4] as int?,
      truckLoadTon: fields[5] as int?,
      estimatedValue: fields[6] as double?,
      requestedInsuranceAmount: fields[7] as double?,
      trafficNumber: fields[8] as String?,
      engineNumber: fields[9] as String?,
      chassisNumber: fields[10] as String?,
      isOwned: fields[11] as bool?,
      isRegistered: fields[12] as bool?,
      garageAddress: fields[13] as String?,
      color: fields[14] as String?,
      vehiclePossessionCertificate: fields[15] as String?,
      isInGoodCondition: fields[16] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, VehicleModel obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.brand)
      ..writeByte(1)
      ..write(obj.model)
      ..writeByte(2)
      ..write(obj.manufacturingYear)
      ..writeByte(3)
      ..write(obj.seatCount)
      ..writeByte(4)
      ..write(obj.passengerCapacity)
      ..writeByte(5)
      ..write(obj.truckLoadTon)
      ..writeByte(6)
      ..write(obj.estimatedValue)
      ..writeByte(7)
      ..write(obj.requestedInsuranceAmount)
      ..writeByte(8)
      ..write(obj.trafficNumber)
      ..writeByte(9)
      ..write(obj.engineNumber)
      ..writeByte(10)
      ..write(obj.chassisNumber)
      ..writeByte(11)
      ..write(obj.isOwned)
      ..writeByte(12)
      ..write(obj.isRegistered)
      ..writeByte(13)
      ..write(obj.garageAddress)
      ..writeByte(14)
      ..write(obj.color)
      ..writeByte(15)
      ..write(obj.vehiclePossessionCertificate)
      ..writeByte(16)
      ..write(obj.isInGoodCondition);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VehicleModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InsuranceModelAdapter extends TypeAdapter<InsuranceModel> {
  @override
  final int typeId = 2;

  @override
  InsuranceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InsuranceModel(
      insuranceType: fields[0] as String?,
      purposeOfUse: fields[1] as String?,
      goodsType: fields[2] as String?,
      isForHire: fields[3] as bool?,
      isDangerousGoods: fields[4] as bool?,
      passengerCount: fields[5] as int?,
      driverCount: fields[6] as int?,
      hasDriverOrOwnerDisability: fields[7] as bool?,
      previousInsuranceCompany: fields[8] as String?,
      previousInsuranceDate: fields[9] as DateTime?,
      previousInsuranceType: fields[10] as String?,
      wasPolicyCancelled: fields[11] as bool?,
      wasPolicyRejected: fields[12] as bool?,
      wasPremiumIncreased: fields[13] as bool?,
      wasLossShared: fields[14] as bool?,
      specificDriverNames: fields[15] as String?,
      coverageWar: fields[16] as bool?,
      coverageRiots: fields[17] as bool?,
      coverageNaturalDisasters: fields[18] as bool?,
      accidentHistory: fields[19] as String?,
      additionalDriverCoverage: fields[20] as bool?,
      passengerCoverage: fields[21] as bool?,
      passengerCoveredCount: fields[22] as int?,
      radioCoverage: fields[23] as bool?,
      insuranceStartDate: fields[24] as DateTime?,
      insuranceEndDate: fields[25] as DateTime?,
      transportsGoodsOrPassengersForHire: fields[26] as bool?,
      garageVehicleCount: fields[27] as int?,
      disabilityOrIllness: fields[28] as String?,
      hasCriminalRecord: fields[29] as bool?,
      wasVehiclePreviouslyInsured: fields[30] as bool?,
      wantsSpecificDriversDiscount: fields[31] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, InsuranceModel obj) {
    writer
      ..writeByte(32)
      ..writeByte(0)
      ..write(obj.insuranceType)
      ..writeByte(1)
      ..write(obj.purposeOfUse)
      ..writeByte(2)
      ..write(obj.goodsType)
      ..writeByte(3)
      ..write(obj.isForHire)
      ..writeByte(4)
      ..write(obj.isDangerousGoods)
      ..writeByte(5)
      ..write(obj.passengerCount)
      ..writeByte(6)
      ..write(obj.driverCount)
      ..writeByte(7)
      ..write(obj.hasDriverOrOwnerDisability)
      ..writeByte(8)
      ..write(obj.previousInsuranceCompany)
      ..writeByte(9)
      ..write(obj.previousInsuranceDate)
      ..writeByte(10)
      ..write(obj.previousInsuranceType)
      ..writeByte(11)
      ..write(obj.wasPolicyCancelled)
      ..writeByte(12)
      ..write(obj.wasPolicyRejected)
      ..writeByte(13)
      ..write(obj.wasPremiumIncreased)
      ..writeByte(14)
      ..write(obj.wasLossShared)
      ..writeByte(15)
      ..write(obj.specificDriverNames)
      ..writeByte(16)
      ..write(obj.coverageWar)
      ..writeByte(17)
      ..write(obj.coverageRiots)
      ..writeByte(18)
      ..write(obj.coverageNaturalDisasters)
      ..writeByte(19)
      ..write(obj.accidentHistory)
      ..writeByte(20)
      ..write(obj.additionalDriverCoverage)
      ..writeByte(21)
      ..write(obj.passengerCoverage)
      ..writeByte(22)
      ..write(obj.passengerCoveredCount)
      ..writeByte(23)
      ..write(obj.radioCoverage)
      ..writeByte(24)
      ..write(obj.insuranceStartDate)
      ..writeByte(25)
      ..write(obj.insuranceEndDate)
      ..writeByte(26)
      ..write(obj.transportsGoodsOrPassengersForHire)
      ..writeByte(27)
      ..write(obj.garageVehicleCount)
      ..writeByte(28)
      ..write(obj.disabilityOrIllness)
      ..writeByte(29)
      ..write(obj.hasCriminalRecord)
      ..writeByte(30)
      ..write(obj.wasVehiclePreviouslyInsured)
      ..writeByte(31)
      ..write(obj.wantsSpecificDriversDiscount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InsuranceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PreviewAndEvaluationFormModelAdapter
    extends TypeAdapter<PreviewAndEvaluationFormModel> {
  @override
  final int typeId = 4;

  @override
  PreviewAndEvaluationFormModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PreviewAndEvaluationFormModel(
      inspectionRequired: fields[0] as bool?,
      inspectionDate: fields[1] as String?,
      inspectorNotes: fields[2] as String?,
      estimatedValue: fields[3] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, PreviewAndEvaluationFormModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.inspectionRequired)
      ..writeByte(1)
      ..write(obj.inspectionDate)
      ..writeByte(2)
      ..write(obj.inspectorNotes)
      ..writeByte(3)
      ..write(obj.estimatedValue);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PreviewAndEvaluationFormModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuotePaymentFormModelAdapter extends TypeAdapter<QuotePaymentFormModel> {
  @override
  final int typeId = 5;

  @override
  QuotePaymentFormModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuotePaymentFormModel(
      totalPremium: fields[0] as double?,
      paymentMethod: fields[1] as String?,
      agreedToTerms: fields[2] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, QuotePaymentFormModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.totalPremium)
      ..writeByte(1)
      ..write(obj.paymentMethod)
      ..writeByte(2)
      ..write(obj.agreedToTerms);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuotePaymentFormModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NewInsuranceModelAdapter extends TypeAdapter<NewInsuranceModel> {
  @override
  final int typeId = 6;

  @override
  NewInsuranceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NewInsuranceModel(
      vehicle: fields[0] as VehicleModel?,
      insurance: fields[1] as InsuranceModel?,
      previewAndEvaluation: fields[2] as PreviewAndEvaluationFormModel?,
      quotePayment: fields[3] as QuotePaymentFormModel?,
    );
  }

  @override
  void write(BinaryWriter writer, NewInsuranceModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.vehicle)
      ..writeByte(1)
      ..write(obj.insurance)
      ..writeByte(2)
      ..write(obj.previewAndEvaluation)
      ..writeByte(3)
      ..write(obj.quotePayment);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NewInsuranceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
