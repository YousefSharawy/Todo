abstract class AuthStates {}

class InitState implements AuthStates {}

class LoginLoading implements AuthStates {}

class GoogleLoginLoading implements AuthStates {}

class RegisterLoading implements AuthStates {}

class LogoutLoading implements AuthStates {}

class StayLoggedInLoading implements AuthStates {}

class SendOTPToUserLoading implements AuthStates {}
class ResendSendOTPToUserLoading implements AuthStates {}

class UpdateUsePasswordLoadding implements AuthStates {}

class LoginSuccess implements AuthStates {}

class GoogleLoginSuccess implements AuthStates {}

class RegisterSuccess implements AuthStates {}

class LogoutSuccess implements AuthStates {}

class StayLoggedInSuccess implements AuthStates {}

class SendOTPToUserSuccss implements AuthStates {}
class ResendSendOTPToUserSuccss implements AuthStates {}

class UpdateUsePasswordSuccss implements AuthStates {}

class LoginError implements AuthStates {
  String message;
  LoginError(this.message);
}

class GoogleLoginError implements AuthStates {
  String message;
  GoogleLoginError(this.message);
}

class RegisterError implements AuthStates {
  String message;
  RegisterError(this.message);
}

class LogoutError implements AuthStates {
  String message;
  LogoutError(this.message);
}

class StayLoggedInError implements AuthStates {
  String message;
  StayLoggedInError(this.message);
}

class SendOTPToUserError implements AuthStates {
  String message;
  SendOTPToUserError(this.message);
}
class ResendSendOTPToUserError implements AuthStates {
  String message;
  ResendSendOTPToUserError(this.message);
}

class UpdateUsePasswordError implements AuthStates {
  String message;
  UpdateUsePasswordError(this.message);
}
