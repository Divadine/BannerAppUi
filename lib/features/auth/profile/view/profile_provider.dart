import 'package:banner_app/features/auth/profile/view/profile_notifier.dart';
import 'package:banner_app/features/auth/profile/view/profile_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileProvider = NotifierProvider<ProfileNotifier, ProfileState>(ProfileNotifier.new);