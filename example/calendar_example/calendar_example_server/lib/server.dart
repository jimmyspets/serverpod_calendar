import 'src/incoming_publication_runtime.dart';
import 'src/free_busy_runtime.dart';

import 'dart:io';

import 'package:serverpod_notifications_server/serverpod_notifications_server.dart'
    as notify;

import 'src/notification_runtime.dart';

import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/serverpod.dart';
import 'src/local_demo.dart';
import 'src/calendar_policy.dart';
import 'src/invitation_runtime.dart';
import 'src/invitation_response_runtime.dart';
import 'src/attendee_counter_runtime.dart';
import 'src/alarm_runtime.dart';
import 'src/scheduling_runtime.dart';
import 'src/feed_policy.dart';
import 'src/feed_transport_probe.dart';

import 'package:serverpod_calendar_feed_server/serverpod_calendar_feed_server.dart'
    as feed;

Future<void> run(List<String> args) async {
  final pod = Serverpod(args);
  if (!{'development', 'test'}.contains(pod.runMode)) {
    throw StateError(
      'This example is configured for local development/test only.',
    );
  }
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode:
            (
              session, {
              required email,
              required accountRequestId,
              required verificationCode,
              required transaction,
            }) async {
              await recordAuthMail('registration', email, verificationCode);
            },
        sendPasswordResetVerificationCode:
            (
              session, {
              required email,
              required passwordResetRequestId,
              required verificationCode,
              required transaction,
            }) async {
              await recordAuthMail('password-reset', email, verificationCode);
            },
      ),
    ],
  );
  notify.NotificationModule.install(
    pod,
    policy: DemoNotificationPolicy(),
    sources: [CalendarNotificationSource()],
    publication: DemoNotificationPublication(),
  );
  const feedDependencies = feed.CalendarFeedDependencies();
  final activationGeneration =
      Platform.environment['CALENDAR_EXAMPLE_TIMEZONE_ACTIVATION_GENERATION'];
  CalendarModule.install(
    pod,
    timezoneActivationGeneration: activationGeneration == null
        ? null
        : int.parse(activationGeneration),
    dependencies: [feedDependencies],
    publicationPolicy: DemoCalendarPublicationPolicy(),
    policy: DemoCalendarPolicy(),
    freeBusyExchanges: CalendarFreeBusyExchangeRuntime(
      host: DemoFreeBusyHost(),
      transport: DemoFreeBusyTransport(),
    ),
    incomingPublications: CalendarIncomingPublicationRuntime(
      host: DemoIncomingPublicationHost(),
    ),
    invitations: CalendarInvitationRuntime(
      host: DemoInvitationHost(),
      addHost: DemoInvitationAddHost(),
      attendeeCounter: CalendarAttendeeCounterRuntime(
        host: DemoAttendeeCounterHost(),
        transport: DemoInvitationResponseTransport(counter: true),
      ),
      attendeeRefresh: CalendarAttendeeRefreshRuntime(
        host: DemoAttendeeRefreshHost(),
        transport: DemoInvitationResponseTransport(refresh: true),
      ),
      responses: CalendarInvitationResponseRuntime(
        options: CalendarInvitationResponseOptions(
          recurringOccurrences: CalendarRecurringResponseOptions(enabled: true),
        ),
        host: DemoInvitationResponseHost(),
        transport: DemoInvitationResponseTransport(),
      ),
    ),
    scheduling: CalendarSchedulingRuntime(
      host: DemoSchedulingHost(),
      transport: DemoSchedulingTransport(),
      addTransport: DemoSchedulingTransport(organizerAdd: true),
      replies: CalendarSchedulingReplyRuntime(host: DemoSchedulingReplyHost()),
      refresh: DemoRefreshHost(),
      counters: CalendarEventCounterRuntime(
        host: DemoCounterHost(),
        transport: DemoSchedulingTransport(declineCounter: true),
      ),
    ),
    alarms: CalendarAlarmRuntime(
      policy: DemoAlarmBackgroundPolicy(),
      delivery: CalendarNotificationDelivery(),
    ),
    availabilityExtensions: [
      CalendarAvailabilityExtensionRegistration(
        name: 'X-CALENDAR-EXAMPLE-LABEL',
        contexts: CalendarAvailabilityExtensionContext.values,
        validate: (value) =>
            value.runes.length <= 256 &&
            !value.contains('\n') &&
            !value.contains('\r'),
      ),
    ],
    options: const CalendarModuleOptions(
      requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
    ),
  );
  final web = pod.config.webServer!;
  feed.CalendarFeedModule.install(
    pod,
    policy: DemoFeedPolicy(),
    dependencies: feedDependencies,
    options: feed.CalendarFeedOptions(
      publicBaseUri: Uri(
        scheme: web.publicScheme,
        host: web.publicHost,
        port: web.publicPort,
        path: '/',
      ),
      allowInsecureLoopback: true,
      requiredGuarantee: CalendarAuthorizationGuarantee.freshCheck,
    ),
  );
  pod.webServer.addRoute(feed.CalendarFeedRoute(pod), '/calendar-feed');
  if (pod.runMode == 'test' &&
      Platform.environment['CALENDAR_EXAMPLE_FEED_TRANSPORT_PROBE'] == 'true') {
    pod.webServer.addRoute(
      FeedTransportProbe(),
      '/calendar-feed-transport-probe',
    );
  }
  await pod.start();
  // A distinct durable wake-up per host; cancellation never interrupts in-flight
  // module work. Duplicate executions remain guarded by module database fences.
  final alarmWakeId = 'calendar-alarm-maintenance:${pod.serverId}';
  await pod.futureCalls.cancel(alarmWakeId);
  await pod.futureCalls
      .callRecurring(identifier: alarmWakeId)
      .every(const Duration(seconds: 15))
      .calendarAlarmMaintenance
      .sweep();
  if (Platform.environment['CALENDAR_EXAMPLE_SEED_DEMO'] == 'true') {
    await seedDemoAccounts(pod);
  }
}
