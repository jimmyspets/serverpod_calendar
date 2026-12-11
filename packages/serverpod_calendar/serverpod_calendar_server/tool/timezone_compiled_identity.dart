import 'dart:convert';
import 'dart:io';

import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';

void main() {
  stdout.writeln(
    jsonEncode(CalendarModule.compiledTimezoneMaintenanceIdentity()),
  );
}
