import 'package:flutter/foundation.dart';

class DriverAppVisibility {
  DriverAppVisibility._();
  static final DriverAppVisibility instance = DriverAppVisibility._();

  static final ValueNotifier<bool> isInForeground = ValueNotifier(true);
}
