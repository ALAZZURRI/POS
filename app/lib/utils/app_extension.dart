import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension StringExtension on String {
  String get toCapital {
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String get getFormattedDate {
    final inputFormat = DateFormat('yyyy-MM-dd HH:mm');
    final inputDate = inputFormat.parse(this);
    final outputFormat = DateFormat('dd/MM/yyyy HH:mm');
    final outputDate = outputFormat.format(inputDate);

    return outputDate.toString();
  }

  String get getTime {
    final DateTime inputDate = DateTime.parse(this);

    // String formattedDateTime = "${dateTime.hour}:${dateTime.minute}";

    final outputFormat = DateFormat('HH:mm');
    final outputDate = outputFormat.format(inputDate);

    return outputDate.toString();
  }

  String get getDateTime {
    final DateTime inputDate = DateTime.parse(this);

    // String formattedDateTime = "${dateTime.hour}:${dateTime.minute}";

    final outputFormat = DateFormat('d MMM  ');
    final outputDate = outputFormat.format(inputDate);

    return outputDate.toString();
  }

  String get getFullDateTime {
    final DateTime inputDate = DateTime.parse(this);

    // String formattedDateTime = "${dateTime.hour}:${dateTime.minute}";

    final outputFormat = DateFormat('d MMM , HH:mm a ');
    final outputDate = outputFormat.format(inputDate);

    return outputDate.toString();
  }
}

extension TimeOfDayExtension on String {
  TimeOfDay toTimeOfDay() {
    final dateTime = DateTime.parse(this).toLocal();
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  }
}

extension IntegetExtension on int? {
  bool get success {
    if (this == 200 || this == 201 || this == 204) {
      return true;
    }
    return false;
  }
}

extension GeneralExtension<T> on T {
  bool get isEnum {
    final split = toString().split('.');
    return split.length > 1 && split[0] == runtimeType.toString();
  }

  String get getEnumString => toString().split('.').last.toCapital;
}

extension IterableExtension<T> on Iterable<T> {
  Iterable<E> mapWithIndex<E>(E Function(int index, T value) f) {
    return Iterable.generate(length).map((i) => f(i, elementAt(i)));
  }
}

extension MapExtension on Map<dynamic, dynamic> {
  String get format {
    if (isEmpty) {
      return '';
    } else {
      final firstKey = entries.first.key;
      final mapValues = entries.first.value;
      return '?$firstKey=$mapValues';
    }
  }
}

//Helper functions
void pop(BuildContext context, int returnedLevel) {
  for (var i = 0; i < returnedLevel; ++i) {
    Navigator.pop(context, true);
  }
}

extension ColorExtension on Color {
  ColorFilter colorFilter() => ColorFilter.mode(this, BlendMode.srcIn);
}

extension ColorExtensions on String {
  Color toColor() {
    String hexColor = replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }
}

extension LocalizedBuildContext on BuildContext {
  ThemeData get currentTheme => Theme.of(this);

  TextTheme get textTheme => Theme.of(this).textTheme;
}
