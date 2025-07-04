import 'dart:developer' as dev;

import 'package:flutter/foundation.dart';

/// To see logs in the debug mode
class Logger {
  static void log({String? functionName, required String msg}) {
    if (kDebugMode) dev.log("${functionName ?? ''}- $msg");
  }
}