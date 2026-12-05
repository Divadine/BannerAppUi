import 'dart:io';

import 'package:banner_app/features/upload/data/enum/enum_method.dart';
import 'package:banner_app/features/upload/view/upload_module_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final uploadModuleProvider = NotifierProvider<UploadModuleNotifier,UploadMethod>(UploadModuleNotifier.new);



