import 'dart:math';

double distanceKm({
  required double fromLat,
  required double fromLng,
  required double toLat,
  required double toLng,
}) {
  const earthRadiusKm = 6371.0;
  final dLat = _rad(toLat - fromLat);
  final dLng = _rad(toLng - fromLng);
  final a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(_rad(fromLat)) * cos(_rad(toLat)) * sin(dLng / 2) * sin(dLng / 2);
  return earthRadiusKm * 2 * atan2(sqrt(a), sqrt(1 - a));
}

double _rad(double degree) => degree * pi / 180;
