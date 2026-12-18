import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
// The production encoder and proof tools use this pinned format.
// ignore: implementation_imports
import 'package:timezone/src/tzdb.dart';
import 'package:timezone/timezone.dart' as tz;

import 'compare_timezone_artifacts.dart';

const keys = ['Test/Activation', 'Test/Activation_Alias'];
const start = -172800000;
const end = 4102617600000;

void main() {
  final parent = Directory('.local/timezone-activation-artifacts');
  final version = NamedZoneResolver.dataVersion;
  final material = NamedZoneResolver.dataIdentityMaterial;
  final original = tzdbDeserialize(
    base64Decode(material.substring(version.length + 1)),
  );
  if (original.any((zone) => keys.contains(zone.name))) {
    throw StateError('The rehearsal timezone keys are already present.');
  }
  final root = jsonDecode(File('toolchain.json').readAsStringSync()) as Map;
  final paths = <String>[];
  for (final (label, release, offset) in [
    ('old', '2098a', 1),
    ('candidate', '2098b', 2),
  ]) {
    final directory = Directory('${parent.path}/$label')
      ..createSync(recursive: true);
    final database = tz.LocationDatabase();
    for (final zone in original) {
      database.add(zone);
    }
    for (final key in keys) {
      database.add(
        tz.Location(
          key,
          [start, DateTime.utc(2030).millisecondsSinceEpoch, end],
          [0, 1, 1],
          [
            tz.TimeZone(Duration.zero, isDst: false, abbreviation: 'T0'),
            tz.TimeZone(
              Duration(hours: offset),
              isDst: false,
              abbreviation: 'T$offset',
            ),
          ],
        ),
      );
    }
    final encoded = Uint8List.fromList(tzdbSerialize(database));
    final artifact = File('${directory.path}/bounded.tzf')
      ..writeAsBytesSync(encoded);
    final manifest = File('${directory.path}/toolchain.json')
      ..writeAsStringSync(
        jsonEncode({
          'timezone': {
            ...root['timezone'] as Map,
            'iana': release,
            'tzfSha256': sha256.convert(encoded).toString(),
          },
        }),
      );
    final embeddedVersion = version.replaceFirst(
      RegExp(r'^iana-[^/]+'),
      'iana-$release',
    );
    final base64 = base64Encode(encoded);
    final embedded =
        StringBuffer('// GENERATED synthetic ADR 0209 rehearsal data.\n')
          ..writeln("const boundedTimezoneVersion = '$embeddedVersion';")
          ..writeln('const boundedTimezoneData =');
    for (var index = 0; index < base64.length; index += 100) {
      embedded.writeln(
        "    '${base64.substring(index, (index + 100).clamp(0, base64.length))}'",
      );
    }
    embedded.writeln(';');
    File('${directory.path}/bounded_timezone_data.dart')
        .writeAsStringSync(embedded.toString());
    paths.addAll([artifact.path, manifest.path]);
  }
  final report = compareTimezoneArtifactFiles(paths, availabilityZones: keys);
  final impacts = report['availabilityZoneImpact'] as Map;
  if (keys.any((key) => !(impacts[key] as List).contains('offsetChanged'))) {
    throw StateError('The rehearsal zone and alias must both change.');
  }
  stdout.writeln(jsonEncode(report['availabilityZoneImpact']));
}
