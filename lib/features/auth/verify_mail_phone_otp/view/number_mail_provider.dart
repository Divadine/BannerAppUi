import 'package:banner_app/features/auth/otp/view/otp_notifier.dart';
import 'package:banner_app/features/auth/otp/view/otp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final verifyOtpProvider = NotifierProvider.autoDispose<OtpNotifier, OtpState>(OtpNotifier.new);
