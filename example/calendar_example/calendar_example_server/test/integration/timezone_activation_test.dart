import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:test/test.dart';

import 'calendar_test.dart'
    show
        createInput,
        failure,
        TestAlarmBackgroundPolicy,
        TestAlarmDeliveryPort,
        TestPolicy;
import 'test_tools/serverpod_test_tools.dart';

const _table = 'public.serverpod_calendar_timezone_activation';

void main() {
  withServerpod('timezone activation admission', (builder, _) {
    late Session session;
    late CalendarService service;
    late TestAlarmDeliveryPort alarmDelivery;

    void admit(int generation) {
      CalendarModule.install(
        session.serverpod,
        policy: TestPolicy(),
        publicationPolicy: _PublicationPolicy(),
        options: const CalendarModuleOptions(
          requiredWriteGuarantee: CalendarAuthorizationGuarantee.freshCheck,
        ),
        timezoneActivationGeneration: generation,
        alarms: CalendarAlarmRuntime(
          policy: TestAlarmBackgroundPolicy(),
          delivery: alarmDelivery,
        ),
      );
      service = CalendarModule.service(session);
    }

    Future<void> installBaseline() async {
      final migration = await File(
        '../../../packages/serverpod_calendar/serverpod_calendar_server/'
        'sql/timezone_activation_baseline_2026e.sql',
      ).readAsString();
      for (final statement in migration.split(';').map((part) => part.trim())) {
        if (statement.startsWith('CREATE TABLE') ||
            statement.startsWith('INSERT INTO')) {
          await session.db.unsafeExecute(statement);
        }
      }
    }

    Future<void> expectClosed() async {
      await expectLater(
        service.create(createInput()),
        failure(CalendarFailureCode.unavailable),
      );
      await expectLater(
        CalendarModule.publicationTransaction(
          session,
          'timezone-activation-probe',
          (_) async => fail('A closed gate entered the publication operation.'),
        ),
        failure(CalendarFailureCode.unavailable),
      );
      expect(
        await CalendarScopeRecord.db.findFirstRow(
          session,
          where: (t) => t.scopeKey.equals('timezone-activation-probe'),
        ),
        isNull,
      );
    }

    setUp(() {
      session = builder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              'alice',
              {},
            ),
          )
          .build();
      alarmDelivery = TestAlarmDeliveryPort();
      admit(1);
    });

    test(
      'an enabled gate reports unavailable if the table is missing',
      () async {
        await expectLater(
          service.create(createInput()),
          failure(CalendarFailureCode.unavailable),
        );
      },
    );

    test(
      'maintenance, digest mismatch and a missing row fail closed',
      () async {
        await installBaseline();
        expect(await service.create(createInput()), isNotNull);
        await session.db.unsafeExecute(
          "UPDATE $_table SET mode = 'maintenance'",
        );
        await expectClosed();
        await session.db.unsafeExecute(
          'UPDATE $_table SET mode = \'active\', '
          '"activeArtifactDigest" = repeat(\'f\', 64)',
        );
        await expectClosed();
        await session.db.unsafeExecute('DELETE FROM $_table');
        await expectClosed();
      },
    );

    test('a generation advance requires a newly admitted service', () async {
      await installBaseline();
      final stale = service;
      await session.db.unsafeExecute('UPDATE $_table SET generation = 2');
      await expectClosed();
      admit(2);
      expect(await service.create(createInput()), isNotNull);
      await expectLater(
        stale.create(createInput()),
        failure(CalendarFailureCode.unavailable),
      );
    });

    test('direct alarm maintenance rejects a closed gate', () async {
      await installBaseline();
      await CalendarModule.runAlarmMaintenance(session);
      await session.db.unsafeExecute("UPDATE $_table SET mode = 'maintenance'");
      await expectLater(
        CalendarModule.runAlarmMaintenance(session),
        failure(CalendarFailureCode.unavailable),
      );
      expect(alarmDelivery.calls, 0);
    });
  });
}

final class _PublicationPolicy implements CalendarPublicationPolicy {
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;

  @override
  Future<bool> authorizePublication(
    Session session,
    CalendarPublicationRequest request,
    Transaction transaction, {
    required bool finalCheck,
  }) async => true;
}
