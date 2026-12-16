import 'package:banner_app/photo_edit/enums/filter_types.dart';
import 'package:flutter_riverpod/legacy.dart';

final imageFilterProvider =
StateProvider<ImageFilterType>((ref) => ImageFilterType.none);