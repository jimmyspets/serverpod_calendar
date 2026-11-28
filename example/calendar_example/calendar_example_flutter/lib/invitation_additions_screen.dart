import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'invitation_timing_label.dart';

class InvitationAdditionsScreen extends StatefulWidget {
  const InvitationAdditionsScreen({super.key, required this.client});

  final Client client;

  @override
  State<InvitationAdditionsScreen> createState() =>
      _InvitationAdditionsScreenState();
}

class _InvitationAdditionsScreenState extends State<InvitationAdditionsScreen> {
  List<cal.CalendarInvitationAddView> _additions = [];
  final _pending = <cal.UuidValue, cal.CalendarInvitationAddCommand>{};
  String? _error;
  cal.CalendarInvitationAddApplyReceipt? _applied;
  bool _busy = true;

  cal.EndpointCalendarInvitation get _api =>
      widget.client.modules.serverpod_calendar.calendarInvitation;

  @override
  void initState() {
    super.initState();
    _run(_read);
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on cal.CalendarException catch (error) {
      if (!mounted) return;
      if (error.code == cal.CalendarFailureCode.staleRevision) {
        setState(() {
          _pending.clear();
          _additions = [];
        });
      }
      setState(() => _error = error.message);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'The request could not be confirmed.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _read() async {
    setState(() => _additions = []);
    final rows = await _api.additions(null);
    if (mounted) setState(() => _additions = rows);
  }

  Future<void> _apply(cal.CalendarInvitationAddView row) => _run(() async {
    final input = _pending.putIfAbsent(
      row.noticeId,
      () => cal.CalendarInvitationAddCommand(
        noticeId: row.noticeId,
        sourceDigest: row.sourceDigest,
        expectedEventRevision: row.eventRevision,
        expectedCalendarRevision: row.calendarRevision,
        expectedApplicationRevision: row.applicationRevision,
        expectedInvitationRevision: row.invitationRevision,
        commandId: const cal.Uuid().v4obj(),
      ),
    );
    final result = await _api.applyAddition(input);
    if (!mounted) return;
    setState(() {
      _pending.remove(row.noticeId);
      _applied = result;
      _additions.removeWhere((item) => item.noticeId == row.noticeId);
    });
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Proposed occurrences'),
      actions: [
        IconButton(
          key: const Key('invitation-additions-refresh'),
          tooltip: 'Reload proposed occurrences',
          onPressed: _busy ? null : () => _run(_read),
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (_busy) const LinearProgressIndicator(),
        if (_error case final error?) Text(error),
        if (_applied != null)
          const Text(
            'Occurrence added to the calendar',
            key: Key('invitation-addition-applied'),
          ),
        if (!_busy && _error == null && _additions.isEmpty)
          const Text('No pending additions'),
        for (final row in _additions)
          Card(
            child: ListTile(
              title: Text(row.summary ?? 'Untitled invitation'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(invitationTimingLabel(row.original)),
                  Text(row.organizer),
                  if (!row.canApply)
                    const Text(
                      'The current series or its saved draft needs review.',
                    ),
                  Wrap(
                    children: [
                      FilledButton(
                        key: ValueKey(
                          'apply-invitation-addition-${row.noticeId}',
                        ),
                        onPressed:
                            !_busy &&
                                (row.canApply ||
                                    _pending.containsKey(row.noticeId))
                            ? () => _apply(row)
                            : null,
                        child: Text(
                          _pending.containsKey(row.noticeId)
                              ? 'Retry apply'
                              : 'Apply addition',
                        ),
                      ),
                      TextButton(
                        key: ValueKey(
                          'dismiss-invitation-addition-${row.noticeId}',
                        ),
                        onPressed: _busy
                            ? null
                            : () => _run(() async {
                                await _api.dismissAddition(row.noticeId);
                                if (mounted) {
                                  setState(
                                    () => _additions.removeWhere(
                                      (item) => item.noticeId == row.noticeId,
                                    ),
                                  );
                                }
                              }),
                        child: const Text('Dismiss'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
