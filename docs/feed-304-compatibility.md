# Feed 304 compatibility on Serverpod 4.1.2

The 4.1.2 workspace's two-host feed smoke test observed a 304 response with
`Content-Length: 0` for a 692-byte selected representation. The response had
the correct ETag and no body. The test originally rejected this length: when a 304 includes
Content-Length, [RFC 9110 section 8.6](https://www.rfc-editor.org/rfc/rfc9110#section-8.6)
requires it to equal the length of the selected 200 response.

The module's route requests an empty stream with no length for 304. The
resolved Relic IO adapter does not send a body for 304, and Dart's HTTP server
then emits length zero. A separate local raw-socket probe reproduced the zero
header using default, nonpersistent, unknown-length, unbuffered and flushed
responses. Passing an empty stream to `dart:io` before close omitted the header,
but the Relic 2.0.0 adapter consumes rather than writes a body on 304. Relic's
response framing also excludes application-supplied Content-Length for 304,
so setting that header in the existing route does not fix the problem.

The two-host feed smoke test temporarily accepted this specific zero length for
Serverpod 4.1.2 with `relic_io` 2.0.1 under
[calendar issue #209](https://github.com/jimmyspets/serverpod_calendar/issues/209).
The wire behavior is tracked in
[Relic issue #454](https://github.com/serverpod/relic/issues/454).
On 2026-12-01, [Relic PR #456](https://github.com/serverpod/relic/pull/456)
merged the fix for HTTP 204 and 304 on the I/O adapter. The newest published
`relic_io` version was still 2.0.1.
[Published versions](https://pub.dev/packages/relic_io/versions)

## Adapter candidate and local validation

In the Relic I/O response writer, the 304 path can commit the response head
through a fresh empty stream after consuming the handler body. Shared framing
still sets the response headers and disables chunking as appropriate. The
adapter-specific change inside the existing body suppression branch is:

```dart
body.consume();
if (statusCode == HttpStatus.notModified) {
  await httpResponse.addStream(const Stream<List<int>>.empty());
}
```

On 2026-11-28, an isolated checkout at `f6c2994` used a path override of
`relic_io` 2.0.1 with this patch. The rest of the lockfile resolved to the
same packages. The Serverpod 4.1.2 host built and the strict
`dart run tool/host_smoke.dart --feeds-only` passed on two synthetic hosts
after removing the test exception in that checkout. The conditional response
omitted Content-Length and returned the matching ETag and zero body bytes
for a 692-byte selected representation. The run also passed HEAD,
revocation, publication withdrawal and competing writes. The first attempt
passed the 304 assertion and stopped at the publisher-withdrawal fixture
because the isolated checkout lacked the synthetic Compose configuration.
The complete rerun used that configuration.

On 2026-12-01, an isolated checkout of merged calendar
`7671ad8424e79d11461fb5ed01cfe7e0bfc34e04` resolved `relic_io` from the exact
[upstream merge commit](https://github.com/serverpod/relic/commit/dbf4119cc3ae5f5f36cfe768af1e77affb867cab).
The rest of the lockfile was unchanged. The example host built and
`dart run tool/host_smoke.dart --feeds-only` passed against two hosts on
dedicated test ports and a fresh synthetic database. The test exception
applies only to the hosted 2.0.1 artifact, so this run enforced the strict 304
assertion alongside HEAD, ETags, revocation and publisher withdrawal.

## Published release validation

On 2026-12-18, the workspace resolved the published Relic IO, Core and
Headers packages at 2.1.1 with the existing Serverpod 4.1.2 and Flutter
3.50.1/Dart 3.14.0 pins. The three Relic packages were the only lockfile
changes. The 2.1 release includes the upstream 304 fix.
[Relic IO changelog](https://pub.dev/packages/relic_io/changelog#210)

The version-specific exception was removed. The smoke test now checks
conditional GET and HEAD for an empty 304 response, the matching ETag and
either an absent Content-Length or the corresponding 200 length. The
locked package resolution, compiled host build and
`dart run tool/host_smoke.dart --feeds-only` passed on two synthetic hosts
with a fresh PostgreSQL test database. The test also verified HEAD 200,
revocation, publication withdrawal and competing writes.

The full pinned `tool/check.ps1` run passed using the 2.1.1 lockfile
from commit `b393949b`. It covered clean-checkout setup, generated
code stability, VM and browser tests, fresh and populated migrations,
two-host process loss and recovery, generated clients and feeds,
connected Flutter and the JavaScript Flutter Web build. The Web build
reported a WebAssembly compatibility diagnostic from the Google
Identity Services dependency. Hosted repository checks were paused.
