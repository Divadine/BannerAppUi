import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'number_mail_provider.dart';

class VerifyOtpController {
  VerifyOtpController(this._ref, this._isMounted, this._type, this._value);

  final WidgetRef _ref;
  final bool Function() _isMounted;
  final OTPType _type;
  final String _value;

  String get maskedValue =>
      _type == OTPType.mobile ? _maskPhone(_value) : _maskMail(_value);

  String _maskPhone(String phone) {
    if (phone.length < 4) return phone;
    return '+91 ******${phone.substring(phone.length - 4)}';
  }

  String _maskMail(String mail) {
    final parts = mail.split('@');
    if (parts.length != 2 || parts[0].isEmpty) return mail;

    final name = parts[0];
    final domain = parts[1];

    if (name.length <= 3) return '${name[0]}***@$domain';
    return '${name[0]}***${name.substring(name.length - 2)}@$domain';
  }

  void onChange(String value) {
    _ref.read(verifyOtpProvider.notifier).onOtpChange(value);
  }

  void onResend() {
    _ref.read(verifyOtpProvider.notifier).onResend();
  }

  Future<void> onContinue() async {
    final ok = await _ref.read(verifyOtpProvider.notifier).verifyOtp();
    if (ok && _isMounted()) {
      AppRoutes.pop(true);
    }
  }
}