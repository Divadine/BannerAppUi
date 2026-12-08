import 'package:banner_app/features/profile/delete_account/delete_account_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'delete_account_state.dart';

final deleteAccountProvider = NotifierProvider<DeleteAccountNotifier, DeleteAccountState>(DeleteAccountNotifier.new);