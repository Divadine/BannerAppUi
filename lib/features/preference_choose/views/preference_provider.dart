
import 'package:banner_app/features/preference_choose/views/preference_notifier.dart';
import 'package:banner_app/features/preference_choose/views/preference_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final preferenceProvider = NotifierProvider.autoDispose<PreferenceNotifier, PreferenceState>(PreferenceNotifier.new);