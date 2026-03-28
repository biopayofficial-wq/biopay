sealed class PaymentResult {}

class PaymentSuccess extends PaymentResult {
  final String transactionId;
  PaymentSuccess(this.transactionId);
}

class PaymentDuplicate extends PaymentResult {
  final String message;
  PaymentDuplicate(this.message);
}

class PaymentInsufficientFunds extends PaymentResult {
  final String message;
  PaymentInsufficientFunds(this.message);
}

class PaymentFailed extends PaymentResult {
  final String error;
  PaymentFailed(this.error);
}
