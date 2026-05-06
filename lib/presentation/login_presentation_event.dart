sealed class LoginPresentationEvent {}

class ShowErrorMessage extends LoginPresentationEvent {
  final String message;
  ShowErrorMessage(this.message);
}

class NavigateToHome extends LoginPresentationEvent {}
