import 'package:flutter_riverpod/flutter_riverpod.dart';

final tripCardExpandedProvider = StateProvider.family<bool, String>(
  (ref, tripId) => true,
);
