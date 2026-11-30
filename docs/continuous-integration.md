# Repository CI checks

The maintainer paused the repository's GitHub Actions **Repository checks**
workflow on 2026-11-30 while roadmap implementation continues. Local validation
uses the existing check entry point and focused suites. Hosted results remain
deferred until the roadmap implementation is finished and the workflow is
re-enabled.

[Repository checks](../.github/workflows/check.yml) wires the existing local checks into GitHub Actions for pull requests, main-branch pushes and manual runs. This implements the CI orchestration required by NFR-14/NFR-15 and [ADR 0018's confirmed requirements](adr/0018-automated-example-and-multiple-instances.md). It runs the currently implemented feature profiles; a green run does not complete the remaining RFC, provider or external-client requirements.

## Jobs and evidence

The inspection job runs [the documentation checker](../tool/check_docs.py), checking repository-relative Markdown targets and consecutive ADR filenames. It compares the relevant base commit with the checked-out commit to select runtime checks. Changes consisting entirely of Markdown skip the expensive runtime job; manual runs and changes without a usable base run the full suite. This preserves focused documentation checks without weakening runtime-change validation.

The runtime job uses the unchanged `./tool/check.ps1` entry point. It checks stable generation, formatting, fatal-info analysis, core/iCalendar/module VM and Chrome suites, real database tests and populated upgrades. It then runs the implemented invitation recovery profiles, including `--range-cycles` for repeated source cancellation/restoration, alarm/notification and organizer/reply process-loss checks, two independent example hosts sharing test storage, generated clients, complete connected Flutter journeys and a release web build. Both host processes and controlled process loss are real; two clients connected to one process do not substitute for that topology.

Checks use a disposable Ubuntu 24.04 x64 runner, existing digest-pinned PostgreSQL/Redis images and newly generated synthetic credentials. Production credentials and real recipients are unnecessary. The workflow has read-only contents permission, disables persisted checkout credentials and has no deployment/publication operation. Test services are removed at the end; no production database or hosting environment is selected.

GitHub job conclusions and the implementation PR carry actual hosted results for each commit. The step summary includes test-success lines. Private configuration, complete local source/transport recordings and credential files are excluded from artifacts. Generated credentials are masked before runtime tests. Newer runs supersede older runs for the same PR/ref. Runtime has a 180-minute aggregate ceiling. The [organizer ADD run](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46264759104) took about 143 minutes before the recurring-master and single-occurrence REFRESH recovery probes and connected journeys were added. Individual probe, lease, transport and browser budgets are unchanged. Local feature development still uses focused checks. Full validation runs at completed batch boundaries.

## Toolchain and browser setup

[The bootstrap](../tool/setup-ci-linux.sh) installs the exact Flutter/Dart pairing in [toolchain.json](../toolchain.json) and activates the pinned Serverpod CLI. The Linux Flutter archive must match the checked-in SHA-256 before extraction. No SDK or workspace dependency version is silently upgraded. The bootstrap only runs in GitHub Actions on Linux x64; it does not configure a local desktop.

The hosted runner supplies Chrome, ChromeDriver, PowerShell, Python and Docker. Browser and driver build prefixes are compared before tests; a mismatch fails explicitly. Actual versions are printed in the run. The core test launcher uses an ephemeral Chrome wrapper with `--no-sandbox` for the disposable Linux runner; local browser configuration is unchanged. Browser-driver tests retain their existing headless configuration.

The selected checkout action is pinned to the full commit for v7.0.1. Sources checked on 2026-10-31: [GitHub workflow syntax](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax), [Ubuntu 24.04 runner inventory](https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2404-Readme.md), [checkout source](https://github.com/actions/checkout/tree/3d3c42e5aac5ba805825da76410c181273ba90b1), and [official Flutter release metadata](https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json). The runner image and browser can change over time; successful evidence belongs to its recorded versions and commit.

When changing Flutter/Dart, verify the new supported pairing and archive in official release metadata, update the version and Linux archive checksum together, and run the existing compatibility checks. Review checkout-action updates against its official release and pin the new full SHA. Pinned timezone-data updates remain governed separately by [the timezone procedure](timezone-data.md). Repository branch-protection settings and package publishing are separate maintainer operations.


## Authenticated free/busy exchange checks

ADR 0180 is covered by the calendar module `test/unit/free_busy_exchange_values_test.dart`, example `test/unit/free_busy_mime_test.dart` and `test/integration/free_busy_exchanges_test.dart` (SDK concurrency 1). From the root, `python tool/metadata_upgrade_smoke.py --freebusy-only` verifies populated legacy cursor preservation; the full upgrade chain retains it. `dart run tool/freebusy_work_smoke.dart` exercises two independent processes, queue/lease races, actual process loss and source/owner/route withdrawal. Build the stopped owned host using `./tool/build-host.ps1`, then run `dart run tool/host_smoke.dart --freebusy-only --freebusy --flutter` for generated JWT clients and the focused connected Flutter journey. Keep database/host/probe harnesses serial. The full check also includes this journey and all prior coverage. No real email or deployment is configured. See [the scoped guide](authenticated-freebusy-exchanges.md).

The ADR 0179 exact-head runtime took about 110 minutes (run 42248235619). The previous ninety-minute limit cancelled run 42036382773 during its final connected Flutter journey. ADR 0180 raised the complete hosted job budget to 150 minutes for the added SDK, two-process recovery and connected UI coverage.


## Native information-publication checks

ADR 0182 adds `test/integration/information_publication_test.dart` to the concurrency-1 SDK group and extends `test/unit/scheduling_mime_test.dart` with PUBLISH. The populated-upgrade chain verifies invitation initialization and complete legacy row preservation. `dart run tool/scheduling_work_smoke.dart --information` groups two-process before/after-commit recovery with competing-worker/acceptance-loss checks for information PUBLISH/cancel/reopen. Build the stopped owned host, then run `dart run tool/host_smoke.dart --information-only --information --flutter` for two JWT hosts and connected Flutter. The complete client/browser journey retains this coverage. Keep storage/probe/host harnesses serial and all transport synthetic. See [the profile](native-event-information-publication.md) and actual validation record; configured checks alone do not establish hosted success.

## Incoming publication checks

ADR 0183 adds `test/integration/incoming_publications_test.dart` to the concurrency-1 SDK group. The populated-upgrade harness checks legacy preservation, empty initial private storage, the nullable cancellation source basis and preservation through retention-index migrations; `python tool/metadata_upgrade_smoke.py --incoming-fresh-only` separately verifies the latest generated fresh schema. `dart run tool/incoming_publication_work_smoke.dart` uses two independent synthetic hosts, loss before/after receive/Add/update/cancellation/reopening commits and current-authority checks on retained retries. Restarted probes allocate fresh local ports to avoid Windows teardown collisions.

After rebuilding the stopped owned host, `dart run tool/host_smoke.dart --incoming-publications-only --incoming-publications --flutter` runs the generated JWT and connected browser journeys. The complete client/browser journeys include the same coverage. These commands are wired into the existing checks; only their recorded results establish success. Keep all database/probe/host harnesses serial and all MIME transport synthetic. See [the scoped profile](incoming-event-publications.md).


## Complete incoming information-publication bundle checks

ADR 0185 adds `test/integration/incoming_publication_bundles_test.dart` to the serial SDK selection and extends the producer regression to require dedicated bundle intake while scalar routes reject it. The generated two-column migration is checked with `python tool/metadata_upgrade_smoke.py --publication-bundles-only`, the latest `--incoming-fresh-only` definition and the complete populated historical chain. No old profile is inferred from source contents.

`dart run tool/incoming_publication_work_smoke.dart --bundles` retains all ten before/after-commit loss cases, checks independent child versions and adds simultaneous two-host intake/Add/child-only Apply. The original command still covers scalar histories. Run database/probe/host harnesses serially. Build the stopped owned host, then use `dart run tool/host_smoke.dart --incoming-publications-only --incoming-publications --flutter` for both master and bundle JWT/MIME and connected review/Add/update/cancel/reopen journeys. The complete client/browser sequence retains both profiles. These configured checks are not evidence of a later commit; see [actual validation](validation-incoming-information-publication-bundles.md). All mail remains synthetic.
