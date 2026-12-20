# Serverpod 4.2.0 dependency alignment

The workspace aligns its CLI, runtime, client, Flutter, authentication
and test packages at Serverpod 4.2.0. Flutter 3.50.1 and Dart 3.14.0
remain pinned. The framework defaults to the Relic native HTTP adapter.
The application continues to use its existing host authorization and
JWT, calendar and synthetic transport contracts. Offline synchronization
and future-call retry policy configuration remain separate features.
[Serverpod 4.2 release notes](https://serverpod.dev/blog/serverpod-4-2)

The CLI regenerated all four targets. The example host, calendar and
notification migrations add the upstream future-call columns
`serializedRetryPolicy` and `failedAttempts`. The latter defaults to
zero. The feed module retains its existing migration registry. The
generated inspection snapshot would repeat calendar schema changes
already shipped by the calendar module. The final example migration
includes only the two upstream columns and migration version markers.

Workspace analysis passed. Applying the generated schema change to a
disposable copy of the populated 4.1.2 synthetic database preserved
rows across 90 checked tables, 58 of them populated. A synthetic queued
future call retained its timestamp and server ID, with a null retry
policy and zero failed attempts. Regenerating the final migration
changed only migration version markers.

The compiled host applied the final migration on a fresh synthetic
database. The strict two-host feed checks passed with both native and
I/O adapters. Both checked conditional GET and HEAD, ETags, response
bodies, revocation and absence of bearer credentials from logs. The I/O
adapter also logged the redacted transport diagnostic. The native
adapter terminated the faulty response without printing that diagnostic.

The focused connected Flutter feed journey and the two-host invitation
bundle process-loss smoke passed. The focused scheduling REFRESH smoke
timed out once before the second transport checkpoint and passed on
retry with additional checkpoint diagnostics. Standalone compiled
worker probes used the I/O fallback because their artifacts do not
bundle the native library. The compiled example host used the native
adapter.

The full pinned repository check passed at `b71c4c054dce`. It covered
generated-code stability, formatting and analysis, VM and Chrome tests,
fresh and populated migrations, two-host process loss and recovery,
authenticated clients, the connected Flutter journey and strict feed
checks on both HTTP adapters. The JavaScript Flutter Web build passed
with a WebAssembly compatibility diagnostic from the Google Identity
Services dependency. Hosted repository checks were paused.

The [4.1 upgrade record](serverpod-4.1-upgrade.md) and
[Relic compatibility record](feed-304-compatibility.md) retain
the prior baseline and evidence.
