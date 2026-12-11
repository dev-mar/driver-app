import 'dart:convert';

import 'package:flutter/foundation.dart';

Future<String> encodeRegistrationJpegBytesToBase64(List<int> bytes) {
  return compute(_registrationJpegToBase64Worker, bytes);
}

String _registrationJpegToBase64Worker(List<int> bytes) => base64Encode(bytes);
