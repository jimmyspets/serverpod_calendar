# First-version package preparation

The eight reusable packages currently share version `0.1.0`. Each has a
package-level Apache 2.0 license, a README, a changelog and a repository URL.
The Serverpod packages declare the serialization and notification dependencies
their generated code imports. The workspace lockfile still resolves the same
dependency versions.

The workspace and example remain private to repository development.
The reusable manifests still use `publish_to: none` and workspace-local
dependencies. A publication decision should verify the intended registry
versions and declare compatible dependency ranges that preserve the supported
Serverpod and timezone behavior. See the [toolchain and development guide](development.md).

## Publication dry runs

The 2026-12-01 audit used disposable copies in a separate Git index. It
removed the workspace and private-publish directives and converted sibling
dependencies to hosted `^0.1.0` constraints. Each copy was
checked with `dart pub publish --dry-run` against pub.dev. No package was uploaded.

| Candidates | Result |
| --- | --- |
| `serverpod_calendar_core`, `serverpod_notifications_client`, `serverpod_notifications_server` | Archive validation reached the exact dependency constraint warnings. The first run additionally found missing `serverpod_serialization` declarations in the two notification manifests. |
| `serverpod_calendar_icalendar`, calendar client/server and feed client/server | Pub could not resolve the unpublished sibling packages through pub.dev. |

All three initial packages then passed with zero warnings after changing
the exact runtime dependency pins to candidate ranges in the disposable copies.
Those ranges were `>=4.1.2 <4.2.0` for direct Serverpod libraries, `^0.11.2`
for timezone and `^3.0.7` for crypto. The five downstream candidates also
passed with zero warnings after staging their unpublished siblings via local `pubspec_overrides.yaml` files. They
reported only dependency-override hints. The three server archives included
their migration registries and migration files.

These were archive checks with a staged dependency graph. Public registry
resolution of the five downstream packages and runtime compatibility across
the candidate ranges still need verification.

### Serverpod 4.2.0 archive rehearsal

The 2026-12-20 audit extracted the eight reusable packages from main at
`89b4fad6` into a disposable Git index. It repeated
`dart pub publish --dry-run` with pinned Dart 3.14.0. In those copies,
the Serverpod constraints were `>=4.2.0 <4.3.0`, timezone was
`^0.11.2`, crypto was `^3.0.7` and sibling constraints were
`^0.1.0`. The workspace manifests remain private.

The core and notification package archives passed with zero warnings
using public dependencies. The five packages that depend on unpublished
siblings passed with zero warnings using local overrides. Pub reported
the expected override hints. Archive listings for the calendar, feed and
notification servers included their migration registries and SQL
migrations. The audit uploaded no packages.

This rehearsal tests the package archives. Public resolution of the
downstream packages still requires published siblings, and the
candidate dependency ranges still need runtime compatibility evidence.

For a public registry, the dependency order is the calendar core and the two
notification packages, followed by the iCalendar package and calendar client,
then the calendar server, then the feed client and server. Later steps may run
as soon as their own dependencies are available. Rerun the publication dry
runs with the final manifests and inspect the server archives for their module
migrations before an upload decision.

The [roadmap release evidence](roadmap.md#release-evidence) also tracks runtime
and external-client checks. The [HTTP 304 record](feed-304-compatibility.md)
documents the strict two-host checks with the released Relic IO 2.1.1 dependency.
