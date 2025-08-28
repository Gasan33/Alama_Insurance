class UserModel {
  int id;
  String fullName;
  String nationality;
  String dateOfBirth;
  String phone;
  String email;
  String password;
  String nationalId;
  String issuePlace;
  String issueDate;

  String expiryDate;

  String city;

  String state;

  String area;

  String street;

  String buildingNumber;

  String residenceType;

  String profession;

  String jobTitle;

  int yearsOfExperience;

  String employerName;

  String employerAddress;

  String employerPhone;

  String employerEmail;

  String financialActivityType;

  String sourceOfFunds;

  double expectedAnnualPremiumAmount;

  bool isInsuranceBeneficiary;

  bool hasFirstDegreeRelativeGovJob;

  String selectPosition;

  String customerCode;

  UserModel({
    required this.id,
    required this.fullName,
    required this.nationality,
    required this.dateOfBirth,
    required this.phone,
    required this.email,
    required this.password,
    required this.nationalId,
    required this.issuePlace,
    required this.issueDate,
    required this.expiryDate,
    required this.city,
    required this.state,
    required this.area,
    required this.street,
    required this.buildingNumber,
    required this.residenceType,
    required this.profession,
    required this.jobTitle,
    required this.yearsOfExperience,
    required this.employerName,
    required this.employerAddress,
    required this.employerPhone,
    required this.employerEmail,
    required this.financialActivityType,
    required this.sourceOfFunds,
    required this.expectedAnnualPremiumAmount,
    required this.isInsuranceBeneficiary,
    required this.hasFirstDegreeRelativeGovJob,
    required this.selectPosition,
    required this.customerCode,
  });

  static UserModel empty() => UserModel(
    id: -1,
    fullName: "",
    nationality: "",
    dateOfBirth: DateTime.now().toString(),
    phone: "",
    email: "",
    password: "",
    nationalId: "",
    issuePlace: "",
    issueDate: DateTime.now().toString(),
    expiryDate: DateTime.now().toString(),
    city: "",
    state: "",
    area: "",
    street: "",
    buildingNumber: "",
    residenceType: "",
    profession: "",
    jobTitle: "",
    yearsOfExperience: 0,
    employerName: "",
    employerAddress: "",
    employerPhone: "",
    employerEmail: "",
    financialActivityType: "",
    sourceOfFunds: "",
    expectedAnnualPremiumAmount: 0.0,
    isInsuranceBeneficiary: false,
    hasFirstDegreeRelativeGovJob: false,
    selectPosition: "",
    customerCode: "",
  );

  bool get isEmpty => id == -1;

  bool get isNotEmpty => !isEmpty;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? -1,
      fullName: json['fullName'] ?? "",
      nationality: json['nationality'] ?? "",
      dateOfBirth: json['dateOfBirth'] ?? "",
      phone: json['phone'] ?? "",
      email: json['email'] ?? "",
      password: json['password'] ?? "",
      nationalId: json['nationalId'] ?? "",
      issuePlace: json['issuePlace'] ?? "",
      issueDate: json['issueDate'] ?? "",
      expiryDate: json['expiryDate'] ?? "",
      city: json['city'] ?? "",
      state: json['state'] ?? "",
      area: json['area'] ?? "",
      street: json['street'] ?? "",
      buildingNumber: json['buildingNumber'] ?? "",
      residenceType: json['residenceType'] ?? "",
      profession: json['profession'] ?? "",
      jobTitle: json['jobTitle'] ?? "",
      yearsOfExperience: json['yearsOfExperience'] ?? 0,
      employerName: json['employerName'] ?? "",
      employerAddress: json['employerAddress'] ?? "",
      employerPhone: json['employerPhone'] ?? "",
      employerEmail: json['employerEmail'] ?? "",
      financialActivityType: json['financialActivityType'] ?? "",
      sourceOfFunds: json['sourceOfFunds'] ?? "",
      expectedAnnualPremiumAmount:
          json['expectedAnnualPremiumAmount']?.toDouble() ?? 0.0,
      isInsuranceBeneficiary: json['isInsuranceBeneficiary'] ?? false,
      hasFirstDegreeRelativeGovJob:
          json['hasFirstDegreeRelativeGovJob'] ?? false,
      selectPosition: json['select_position'] ?? "",
      customerCode: json['customerCode'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "fullName": fullName,
      "nationality": nationality,
      "dateOfBirth": dateOfBirth,
      "phone": phone,
      "email": email,
      "password": password,
      "nationalId": nationalId,
      "issuePlace": issuePlace,
      "issueDate": issueDate,
      "expiryDate": expiryDate,
      "city": city,
      "state": state,
      "area": area,
      "street": street,
      "buildingNumber": buildingNumber,
      "residenceType": residenceType,
      "profession": profession,
      "jobTitle": jobTitle,
      "yearsOfExperience": yearsOfExperience,
      "employerName": employerName,
      "employerAddress": employerAddress,
      "employerPhone": employerPhone,
      "employerEmail": employerEmail,
      "financialActivityType": financialActivityType,
      "sourceOfFunds": sourceOfFunds,
      "expectedAnnualPremiumAmount": expectedAnnualPremiumAmount,
      "isInsuranceBeneficiary": isInsuranceBeneficiary,
      "hasFirstDegreeRelativeGovJob": hasFirstDegreeRelativeGovJob,
      "select_position": selectPosition,
      "customerCode": customerCode,
    };
  }
}
