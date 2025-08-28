
import 'insurance_model.dart';
import 'preview_and_evaluation_model.dart';
import 'quote_payment_model.dart';
import 'vehicle_model.dart';






class NewInsuranceModel {

  VehicleModel? vehicle;

  InsuranceModel? insurance;

  PreviewAndEvaluationFormModel? previewAndEvaluation;

  QuotePaymentFormModel? quotePayment;

  NewInsuranceModel({
    this.vehicle,
    this.insurance,
    this.previewAndEvaluation,
    this.quotePayment,
  });

  factory NewInsuranceModel.fromJson(Map<String, dynamic> json) =>
      NewInsuranceModel(
        vehicle: json['vehicle'] != null
            ? VehicleModel.fromJson(json['vehicle'])
            : null,
        insurance: json['insurance'] != null
            ? InsuranceModel.fromJson(json['insurance'])
            : null,
        previewAndEvaluation: json['previewAndEvaluation'] != null
            ? PreviewAndEvaluationFormModel(
                inspectionRequired:
                    json['previewAndEvaluation']['inspectionRequired'],
                inspectionDate: json['previewAndEvaluation']['inspectionDate'],
                inspectorNotes: json['previewAndEvaluation']['inspectorNotes'],
                estimatedValue: json['previewAndEvaluation']['estimatedValue']
                    ?.toDouble(),
              )
            : null,
        quotePayment: json['quotePayment'] != null
            ? QuotePaymentFormModel(
                totalPremium: json['quotePayment']['totalPremium']?.toDouble(),
                paymentMethod: json['quotePayment']['paymentMethod'],
                agreedToTerms: json['quotePayment']['agreedToTerms'],
              )
            : null,
      );

  Map<String, dynamic> toJson() => {
    "vehicle": vehicle?.toJson(),
    "insurance": insurance?.toJson(),
    "previewAndEvaluation": previewAndEvaluation != null
        ? {
            "inspectionRequired": previewAndEvaluation?.inspectionRequired,
            "inspectionDate": previewAndEvaluation?.inspectionDate,
            "inspectorNotes": previewAndEvaluation?.inspectorNotes,
            "estimatedValue": previewAndEvaluation?.estimatedValue,
          }
        : null,
    "quotePayment": quotePayment != null
        ? {
            "totalPremium": quotePayment?.totalPremium,
            "paymentMethod": quotePayment?.paymentMethod,
            "agreedToTerms": quotePayment?.agreedToTerms,
          }
        : null,
  };
}
