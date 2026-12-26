import 'dart:math' as math;
import 'package:maplibre/maplibre.dart';

/// Decodes a Google Encoded Polyline string into a list of [Geographic] points.
List<Geographic> decodePolyline(String encoded, {int precision = 5}) {
  if (encoded.isEmpty) {
    return const [];
  }

  final coordinates = <Geographic>[];
  final factor = math.pow(10, precision).toDouble();
  var index = 0;
  var lat = 0;
  var lng = 0;

  while (index < encoded.length) {
    var shift = 0;
    var result = 0;
    int byte;

    do {
      byte = encoded.codeUnitAt(index++) - 63;
      result |= (byte & 0x1f) << shift;
      shift += 5;
    } while (byte >= 0x20 && index < encoded.length);

    lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

    if (index >= encoded.length) break;

    shift = 0;
    result = 0;

    do {
      byte = encoded.codeUnitAt(index++) - 63;
      result |= (byte & 0x1f) << shift;
      shift += 5;
    } while (byte >= 0x20 && index < encoded.length);

    lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

    coordinates.add(Geographic(lon: lng / factor, lat: lat / factor));
  }

  return coordinates;
}
