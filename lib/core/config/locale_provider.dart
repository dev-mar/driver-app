import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = StateProvider<Locale?>((ref) => null);

List<Locale> get supportedLocales => const [
      Locale('es'),
      Locale('en'),
    ];

