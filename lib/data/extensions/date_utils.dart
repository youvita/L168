import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class DateUtil {

  static DateTime now() {
    return DateTime.now();
  }

  static DateTime dateTime(String? stringDateTime) {
    if (stringDateTime?.length != 12) return DateTime.parse(stringDateTime ?? '');
    String format = '${stringDateTime?.substring(0, 8)}T${stringDateTime?.substring(8)}';
    return DateTime.parse(format);
  }

  // static DateTime convertDateTimeZoneString(String? stringDateTime) {
  //   if (stringDateTime == null) return DateTime.now();
  //   return DateTime.parse(stringDateTime);
  // }

  static String convertDateTimeString(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyyMMddhhmm', Intl.defaultLocale).format(date);
  }

  static String convertDateString(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyyMMdd', Intl.defaultLocale).format(date);
  }

  static String convertTimeString(DateTime? date) {
    if (date == null) return '';
    return DateFormat('HHmm', Intl.defaultLocale).format(date);
  }

  static String formatDateYYYY(DateTime date) {
    return DateFormat('yyyy', Intl.defaultLocale).format(date);
  }

  static String formatDateYYYYMM(DateTime date) {
    return DateFormat('yyyyMM', Intl.defaultLocale).format(date);
  }

  static String formatDateYYYYMMMMDD(DateTime date) {
    return DateFormat('yyyyMMMMdd', Intl.defaultLocale).format(date);
  }

  static String formatDateEEEEDDMMMMYYYY(DateTime date) {
    Intl.defaultLocale = 'km';
    return DateFormat('EEEE dd MMMM yyyy').format(date);
  }

  static String formatTimeHHMM(DateTime date) {
    return DateFormat('hh:mm a', Intl.defaultLocale).format(date);
  }

  static String formatDateTime(String? stringDateTime) {
    if(stringDateTime == null) return '';
    return DateFormat('yyyyMMdd mm:ss', Intl.defaultLocale).format(DateTime.parse(stringDateTime));
  }

  static String formatDateMMMM(DateTime date) {
    return DateFormat('MMMM', Intl.defaultLocale).format(date);
  }

  static String formatDateDDMMMMYYYY(DateTime date) {
    return DateFormat('dd MMMM yyyy hh:mm a', Intl.defaultLocale).format(date);
  }

}
