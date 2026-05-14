import 'dart:convert';

enum OpeningStatus {
  open,
  closed,
  unknown;

  String get label {
    return switch (this) {
      OpeningStatus.open => '营业中',
      OpeningStatus.closed => '已打烊',
      OpeningStatus.unknown => '营业状态未知',
    };
  }
}

class OpeningHoursInterpreter {
  const OpeningHoursInterpreter();

  OpeningStatus statusFor(String? openingHoursJson, DateTime now) {
    if (openingHoursJson == null || openingHoursJson.trim().isEmpty) {
      return OpeningStatus.unknown;
    }
    final parsed = _decode(openingHoursJson);
    if (parsed == null) return OpeningStatus.unknown;
    final text = [
      parsed['text'],
      parsed['openTime'],
      parsed['openTimeToday'],
      parsed['openTimeWeek'],
    ].whereType<String>().join(';');
    if (text.trim().isEmpty) return OpeningStatus.unknown;
    if (RegExp(r'24\s*小时|全天').hasMatch(text)) return OpeningStatus.open;
    final intervals = _intervals(text);
    if (intervals.isEmpty) return OpeningStatus.unknown;
    final minutes = now.hour * 60 + now.minute;
    for (final interval in intervals) {
      final start = interval.$1;
      final end = interval.$2;
      if (start <= end) {
        if (minutes >= start && minutes <= end) return OpeningStatus.open;
      } else {
        if (minutes >= start || minutes <= end) return OpeningStatus.open;
      }
    }
    return OpeningStatus.closed;
  }

  Map<String, dynamic>? _decode(String source) {
    try {
      final value = jsonDecode(source);
      if (value is Map<String, dynamic>) return value;
      if (value is Map) {
        return value.map((key, value) => MapEntry(key.toString(), value));
      }
      return {'text': value.toString()};
    } catch (_) {
      return {'text': source};
    }
  }

  List<(int, int)> _intervals(String text) {
    final matches = RegExp(
      r'(\d{1,2})[:：](\d{2})\s*[-~至到]\s*(\d{1,2})[:：](\d{2})',
    ).allMatches(text);
    return matches.map((match) {
      final startHour = int.parse(match.group(1)!);
      final startMinute = int.parse(match.group(2)!);
      final endHour = int.parse(match.group(3)!);
      final endMinute = int.parse(match.group(4)!);
      return (startHour * 60 + startMinute, endHour * 60 + endMinute);
    }).toList();
  }
}
