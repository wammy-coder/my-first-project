const bool razorpaySupported = false;

class RazorpayPaymentResult {
  final String paymentId;
  final String orderId;
  final String signature;

  const RazorpayPaymentResult({
    required this.paymentId,
    required this.orderId,
    required this.signature,
  });
}

Future<RazorpayPaymentResult> openRazorpayCheckout({
  required String keyId,
  required String orderId,
  required int amountPaise,
  required String name,
  required String email,
  required String mobile,
  required String description,
}) {
  throw UnsupportedError(
    'Razorpay Checkout Android/iOS app par chalega. Chrome par payment test nahi hoga.',
  );
}
