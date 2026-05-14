import 'dart:convert';

import 'package:eatable/core/services/opening_hours_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('opening interpreter detects open and closed intervals', () {
    const service = OpeningHoursInterpreter();
    final source = jsonEncode({'text': '09:00-14:00;17:00-21:30'});

    expect(
      service.statusFor(source, DateTime(2026, 5, 13, 12)),
      OpeningStatus.open,
    );
    expect(
      service.statusFor(source, DateTime(2026, 5, 13, 15)),
      OpeningStatus.closed,
    );
  });

  test('opening interpreter handles overnight and unknown values', () {
    const service = OpeningHoursInterpreter();

    expect(
      service.statusFor('20:00-02:00', DateTime(2026, 5, 13, 1)),
      OpeningStatus.open,
    );
    expect(
      service.statusFor('营业时间以门店为准', DateTime(2026, 5, 13, 12)),
      OpeningStatus.unknown,
    );
  });
}
