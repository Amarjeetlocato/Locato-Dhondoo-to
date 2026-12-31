// ignore: avoid_web_libraries_in_flutter
import 'dart:convert';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
// ignore: avoid_web_libraries_in_flutter
import 'dart:js' as js;

void openPlatformRazorpayCheckout({
  required String keyId,
  required String orderId,
  required double amount,
  required String currency,
  required String businessName,
  required String userEmail,
  required String userPhone,
  required void Function(Map<String, dynamic> response) onSuccess,
  required void Function(String error) onFailure,
  required void Function() onDismiss,
}) {
  try {
    // 1. Ensure Razorpay checkout.js script is attached
    if (html.document.querySelector(
            'script[src="https://checkout.razorpay.com/v1/checkout.js"]') ==
        null) {
      final script = html.ScriptElement()
        ..src = 'https://checkout.razorpay.com/v1/checkout.js'
        ..async = true;
      html.document.head?.append(script);
    }

    // 2. Set global callbacks for Dart-JS interop
    js.context['onRazorpaySuccess'] = (dynamic responseData) {
      try {
        final Map<String, dynamic> map = responseData is String
            ? jsonDecode(responseData)
            : Map<String, dynamic>.from(responseData as Map);
        onSuccess(map);
      } catch (_) {
        onSuccess({});
      }
    };

    js.context['onRazorpayFailure'] = (dynamic errorData) {
      onFailure(errorData?.toString() ?? 'Razorpay payment failed');
    };

    js.context['onRazorpayDismiss'] = () {
      onDismiss();
    };

    // Amount in paise (e.g. 14900 paise for ₹149.00)
    final amountInPaise = (amount * 100).toInt();

    final isMockOrder = orderId.startsWith('order_rzp_mock_');

    final options = {
      'key': keyId,
      'amount': amountInPaise,
      'currency': currency,
      'name': 'Dhondoo To',
      'description':
          '${businessName.isNotEmpty ? businessName : 'Payment'} (₹${amount.toStringAsFixed(0)})',
      'image': 'https://dhondoto.com/icons/Icon-512.png',
      if (orderId.isNotEmpty && !isMockOrder) 'order_id': orderId,
      'prefill': {
        'name': businessName,
        'email': userEmail,
        'contact': userPhone,
      },
      'theme': {
        'color': '#1A237E',
      },
    };

    // 3. Open Razorpay Checkout via JS eval
    js.context.callMethod('eval', [
      '''
      (function(opts) {
        opts.handler = function(response) {
          window.onRazorpaySuccess(JSON.stringify(response || {}));
        };
        opts.modal = {
          ondismiss: function() {
            window.onRazorpayDismiss();
          }
        };
        
        function launch() {
          var rzp = new Razorpay(opts);
          rzp.on('payment.failed', function(resp) {
            window.onRazorpayFailure(JSON.stringify(resp.error || resp));
          });
          rzp.open();
        }

        if (typeof Razorpay === 'undefined') {
          var script = document.createElement('script');
          script.src = 'https://checkout.razorpay.com/v1/checkout.js';
          script.onload = launch;
          document.head.appendChild(script);
        } else {
          launch();
        }
      })(${jsonEncode(options)});
      '''
    ]);
  } catch (e) {
    onFailure(e.toString());
  }
}
