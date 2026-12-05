
import 'package:banner_app/features/auth/signup/view/signup_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final signInProvider = NotifierProvider(SignupNotifier.new);