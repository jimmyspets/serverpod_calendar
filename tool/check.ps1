param([switch]$SkipBrowser)
. "$PSScriptRoot/common.ps1"
Assert-Toolchain
$previousInvitationKernel = $env:CALENDAR_TEST_INVITATION_PROBE_KERNEL
$invitationProbeKernel = Join-Path $WorkspaceRoot ".local/invitation-work-check-$PID.dill"
Push-Location $WorkspaceRoot
try {
  Invoke-Checked flutter @('pub', 'get', '--enforce-lockfile')
  Invoke-Checked dart @('run', 'tool/setup.dart')
  # Re-generation must leave the checked-in protocol/test tools unchanged.
  $generatedRoots = @(
    'packages/serverpod_calendar_feed/serverpod_calendar_feed_server/lib/src/generated',
    'packages/serverpod_calendar_feed/serverpod_calendar_feed_server/test/integration/test_tools',
    'packages/serverpod_calendar_feed/serverpod_calendar_feed_client/lib',
    'packages/serverpod_notifications/serverpod_notifications_server/lib/src/generated',
    'packages/serverpod_notifications/serverpod_notifications_server/test/integration/test_tools',
    'packages/serverpod_notifications/serverpod_notifications_client/lib',
    'packages/serverpod_calendar/serverpod_calendar_server/lib/src/generated',
    'packages/serverpod_calendar/serverpod_calendar_server/test/integration/test_tools',
    'packages/serverpod_calendar/serverpod_calendar_client/lib',
    'example/calendar_example/calendar_example_server/lib/src/generated',
    'example/calendar_example/calendar_example_server/test/integration/test_tools',
    'example/calendar_example/calendar_example_client/lib'
  )
  function Get-GeneratedState {
    $state = @{}
    foreach ($relative in $generatedRoots) {
      Get-ChildItem -LiteralPath (Join-Path $WorkspaceRoot $relative) -Recurse -File | ForEach-Object {
        $state[$_.FullName] = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
      }
    }
    return $state
  }
  $before = Get-GeneratedState
  & "$PSScriptRoot/generate.ps1"
  $after = Get-GeneratedState
  if ($before.Count -ne $after.Count) { throw 'Generated file list changed. Review and commit generation output.' }
  foreach ($name in $before.Keys) {
    if ($before[$name] -ne $after[$name]) { throw "Generated output changed: $name" }
  }
  $dartFiles = Get-ChildItem tool,packages,example -Recurse -File -Filter '*.dart' |
    Where-Object { $_.FullName -notmatch '[\\/](\.dart_tool|build|\.serverpod|generated|protocol|test_tools)[\\/]' -and $_.Name -notlike '*_client.dart' } |
    Select-Object -ExpandProperty FullName
  # Windows batch entry points have a short command-line limit.
  for ($offset = 0; $offset -lt $dartFiles.Count; $offset += 25) {
    $last = [Math]::Min($offset + 24, $dartFiles.Count - 1)
    Invoke-Checked dart (@('format', '--output=none', '--set-exit-if-changed') + $dartFiles[$offset..$last])
  }
  Invoke-Checked dart @('analyze', '--fatal-infos')
  Push-Location (Join-Path $WorkspaceRoot 'packages/serverpod_calendar_core')
  try {
    Invoke-Checked dart @('test')
    if (-not $SkipBrowser) { Invoke-Checked dart @('test', '--platform', 'chrome') }
  }
  finally { Pop-Location }
  Push-Location (Join-Path $WorkspaceRoot 'packages/serverpod_calendar_icalendar')
  try {
    Invoke-Checked dart @('test')
    if (-not $SkipBrowser) { Invoke-Checked dart @('test', '--platform', 'chrome') }
  }
  finally { Pop-Location }
  Push-Location (Join-Path $WorkspaceRoot 'packages/serverpod_calendar/serverpod_calendar_server')
  try {
    Invoke-Checked dart @('test', 'test/unit')
    if (-not $SkipBrowser) { Invoke-Checked dart @('test', '--platform', 'chrome', 'test/unit') }
  }
  finally { Pop-Location }
  Push-Location (Join-Path $WorkspaceRoot 'packages/serverpod_calendar_feed/serverpod_calendar_feed_server')
  try { Invoke-Checked dart @('test', 'test/unit') }
  finally { Pop-Location }
  Push-Location $ExampleFlutter
  try { Invoke-Checked flutter @('test', '--no-pub', 'test') }
  finally { Pop-Location }
  & "$PSScriptRoot/reset-test.ps1"
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', 'test/unit') }
  finally { Pop-Location }
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/calendar_test.dart', 'test/integration/incoming_publications_test.dart', 'test/integration/incoming_publication_bundles_test.dart', 'test/integration/notification_test.dart', 'test/integration/feed_test.dart', 'test/integration/scheduling_test.dart', 'test/integration/scheduling_replies_test.dart', 'test/integration/recurring_scheduling_replies_test.dart', 'test/integration/item_text_metadata_test.dart', 'test/integration/item_category_search_test.dart', 'test/integration/invitation_test.dart', 'test/integration/invitation_adoption_test.dart', 'test/integration/invitation_application_test.dart', 'test/integration/invitation_cancellation_test.dart', 'test/integration/invitation_cancellation_application_test.dart', 'test/integration/imip_ingress_test.dart') }
  finally { Pop-Location }
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/invitation_responses_test.dart', 'test/integration/invitation_suffix_responses_test.dart', 'test/integration/event_refresh_test.dart', 'test/integration/attendee_event_refresh_test.dart', 'test/integration/known_series_event_add_test.dart', 'test/integration/event_counter_test.dart', 'test/integration/attendee_event_counter_test.dart', 'test/integration/organizer_event_add_test.dart') }
  finally { Pop-Location }
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/occurrence_queries_test.dart', 'test/integration/event_future_cancellation_test.dart', 'test/integration/event_future_content_test.dart', 'test/integration/source_adoption_test.dart') }
  finally { Pop-Location }
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/recurring_invitations_test.dart', 'test/integration/instance_invitations_test.dart', 'test/integration/instance_invitation_application_test.dart', 'test/integration/instance_invitation_responses_test.dart', 'test/integration/range_invitations_test.dart', 'test/integration/range_invitation_application_test.dart', 'test/integration/range_cancellation_application_test.dart', 'test/integration/range_cancellation_composition_test.dart', 'test/integration/range_cancellation_lifecycle_test.dart', 'test/integration/range_restoration_application_test.dart', 'test/integration/restoration_master_composition_test.dart', 'test/integration/restoration_master_lifecycle_test.dart', 'test/integration/restoration_single_application_test.dart', 'test/integration/restoration_range_application_test.dart') }
  finally { Pop-Location }
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--incoming-fresh-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--detached-bundle-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--subject-freebusy-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--task-cutoff-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--task-future-content-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--event-future-content-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--refresh-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--attendee-refresh-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--known-add-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--organizer-counter-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--attendee-counter-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--organizer-add-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--instance-refresh-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--instance-counter-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--reply-batch-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py', '--suffix-response-upgrade-only')
  Invoke-Checked python @('tool/metadata_upgrade_smoke.py')
  Invoke-Checked python @('tool/timezone_activation_smoke.py')
  Invoke-Checked python @('tool/timezone_scope_capture_smoke.py')
  Invoke-Checked python @('tool/timezone_calendar_scan_smoke.py')
  Invoke-Checked python @('tool/timezone_event_inventory_smoke.py')
  Invoke-Checked python @('tool/timezone_task_rule_inventory_smoke.py')
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/timezone_activation_test.dart') }
  finally { Pop-Location }
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('test', '--concurrency=1', 'test/integration/invitation_bundles_test.dart', 'test/integration/bundled_invitation_updates_test.dart', 'test/integration/bundled_invitation_lifecycle_test.dart', 'test/integration/bundled_invitation_responses_test.dart', 'test/integration/bundled_occurrence_responses_test.dart', 'test/integration/recurring_response_selection_test.dart', 'test/integration/free_busy_exchanges_test.dart', 'test/integration/subject_free_busy_export_test.dart', 'test/integration/information_publication_test.dart', 'test/integration/information_occurrence_publication_test.dart') }
  finally { Pop-Location }
  # The worker scenarios launch independent processes, including each replacement.
  # Reuse the freshly compiled probe across those launches.
  Push-Location $ExampleServer
  try { Invoke-Checked dart @('compile', 'kernel', 'test/support/invitation_work_probe.dart', '-o', $invitationProbeKernel) }
  finally { Pop-Location }
  $env:CALENDAR_TEST_INVITATION_PROBE_KERNEL = $invitationProbeKernel
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--bundles')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--bundle-responses')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--bundle-occurrence-responses')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--recurring-responses')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--suffix-responses')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--attendee-refresh')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--recurring-refresh')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--instance-refresh')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--attendee-counter')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--instance-counter')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--known-add')
  Invoke-Checked dart @('run', 'tool/freebusy_work_smoke.dart')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--information')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--information-occurrences')
  Invoke-Checked dart @('run', 'tool/incoming_publication_work_smoke.dart')
    Invoke-Checked dart @('run', 'tool/incoming_publication_work_smoke.dart', '--bundles')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--recurring')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--instances')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--ranges')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--occurrence-applications')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-applications')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-cancellations')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-compositions')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-lifecycle')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-restorations')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--restoration-compositions')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--restored-lifecycle')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--restored-singles')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--restored-ranges')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--range-cycles')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--native-future')
  Invoke-Checked dart @('run', 'tool/invitation_work_smoke.dart', '--instance-responses')
  Invoke-Checked dart @('run', 'tool/alarm_work_smoke.dart')
  Invoke-Checked dart @('run', 'tool/alarm_work_smoke.dart', '--task-cutoff')
  Invoke-Checked dart @('run', 'tool/alarm_work_smoke.dart', '--event-future-content')
  Invoke-Checked dart @('run', 'tool/notification_work_smoke.dart')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--exceptional-range')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--cutoff-lifecycle')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--refresh')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--recurring-refresh')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--instance-refresh')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--counter')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--accept-instance-counter')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--organizer-add')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--replies')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--replies', '--recurring')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--replies', '--instances')
  Invoke-Checked dart @('run', 'tool/scheduling_work_smoke.dart', '--reply-batch')
  & "$PSScriptRoot/build-host.ps1"
  $smokeArgs = @('run', 'tool/host_smoke.dart')
  if (-not $SkipBrowser) { $smokeArgs += '--flutter' }
  if (-not $SkipBrowser) { & "$PSScriptRoot/setup-webdriver.ps1" }
  Invoke-Checked dart $smokeArgs
  $previousHttpAdapter = $env:SERVERPOD_HTTP_ADAPTER
  try {
    $env:SERVERPOD_HTTP_ADAPTER = 'io'
    Invoke-Checked dart @('run', 'tool/host_smoke.dart', '--feeds-only')
  } finally { $env:SERVERPOD_HTTP_ADAPTER = $previousHttpAdapter }
  Push-Location $ExampleFlutter
  try { Invoke-Checked flutter @('build', 'web', '--no-pub') }
  finally { Pop-Location }
  Write-Host 'All requested local checks passed.'
} finally {
  $env:CALENDAR_TEST_INVITATION_PROBE_KERNEL = $previousInvitationKernel
  if (Test-Path -LiteralPath $invitationProbeKernel) { Remove-Item -LiteralPath $invitationProbeKernel }
  Pop-Location
}
