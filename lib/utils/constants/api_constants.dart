class ApiConstants {
  /// Account Authentication End Points
  static const String loginEndPoint = "Auth/login";
  static const String registerEndPoint = "Auth/register";
  static const String verifyOtpCodeEndPoint = "Auth/verify-otp";
  static const String resendOtpCodeEndPoint = "Auth/resend-otp";
  static const String forgetPasswordEndPoint = "Auth/forgot-password";
  static const String verifyResetPasswordOtpCodeEndPoint = "Auth/verify-reset-otp";
  static const String resetPasswordTokenEndPoint = "Auth/reset-password-token";
  static const String updateProfileEndPoint = "Auth/update";
  static const String profileEndPoint = "Auth/get-profile";
  static const String uploadUserImageEndPoint = "Auth/upload-image";
  static const String getUserImagesByRequestEndPoint = "Auth/imagesByRequest";
  static const String getUserCustomerIdImageEndPoint = "Auth/customerIdimage";
  static const String logoutEndPoint = "logout";


  // static const String googleEmailCheckEndPoint = "email/check";
  // static const String emailValidateCodeEndPoint = "verify/email";

  /// Insurance End Points
  static const String submitFullInsuranceEndPoint = "FullInsurance/submit";
  static const String getFullInsuranceByIDEndPoint = "FullInsurance";
  static const String getCustomerFullInsuranceByCustomerIDEndPoint = "FullInsurance/by-customer";
  static const String uploadInsuranceImageEndPoint = "FullInsurance/upload-images";
  static const String getInsuranceByImageIdEndPoint = "FullInsurance/image";
  static const String getInsuranceImagesByRequestIdEndPoint = "FullInsurance/imagesByRequest";

  /// Drop Down Menus End Points
  static const String getDropDownMenusEndPoint = "Menus/all";
  static const String getDropDownMenusModelsEndPoint = "Menus/models";



}
