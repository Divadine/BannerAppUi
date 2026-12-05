
import 'package:banner_app/features/auth/login/view/login_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'login_notifier.dart';

final loginProvider = NotifierProvider<LoginNotifier,LoginState>(LoginNotifier.new);