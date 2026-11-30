import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'invitation_timing_label.dart';

class EventCounterScreen extends StatefulWidget {
  const EventCounterScreen({
    super.key,
    required this.client,
    required this.eventId,
  });

  final Client client;
  final cal.UuidValue eventId;

  @override
  State<EventCounterScreen> createState() => _EventCounterScreenState();
}

class _EventCounterScreenState extends State<EventCounterScreen> {
  List<cal.CalendarEventCounterView> _proposals = [];
  cal.CalendarEventCounterDecision? _pending;
  bool _busy = true;
  String? _error;

  cal.EndpointCalendarEvent get _api =>
      widget.client.modules.serverpod_calendar.calendarEvent;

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
      setState(() {
        _error = error.message;
        if (error.code == cal.CalendarFailureCode.staleRevision) {
          _pending = null;
          _proposals = [];
        }
      });
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'The decision could not be confirmed.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _read() async {
    final results = await _api.listEventCounters(widget.eventId);
    if (mounted) setState(() => _proposals = results);
  }

  Future<void> _decide(cal.CalendarEventCounterView row, bool accept) =>
      _run(() async {
        final input = _pending ??= cal.CalendarEventCounterDecision(
          eventId: widget.eventId,
          proposalId: row.proposalId,
          publicationId: row.publicationId,
          generation: row.publicationGeneration,
          expectedEventRevision: row.eventRevision,
          sourceDigest: row.sourceDigest,
          commandId: const cal.Uuid().v4obj(),
          accept: accept,
        );
        await _api.decideEventCounter(input);
        if (!mounted) return;
        setState(() => _pending = null);
        await _read();
      });

  bool _enabled(cal.CalendarEventCounterView row, bool accept) {
    final pending = _pending;
    return !_busy &&
        (pending == null
            ? (accept ? row.canAccept : row.canDecline)
            : pending.proposalId == row.proposalId && pending.accept == accept);
  }

  Future<void> _source(cal.CalendarEventCounterView row) => _run(() async {
    final source = await _api.eventCounterSource(
      widget.eventId,
      row.proposalId,
    );
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Private proposal source'),
        content: SingleChildScrollView(
          child: SelectableText(source, key: const Key('event-counter-source')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Timing proposals'),
      actions: [
        IconButton(
          tooltip: 'Reload proposals',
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
        if (!_busy && _error == null && _proposals.isEmpty)
          const Text('No timing proposals'),
        for (final row in _proposals)
          Card(
            key: ValueKey('event-counter-${row.proposalId}'),
            child: ListTile(
              title: Text(invitationTimingLabel(row.timing)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(row.attendee),
                  if (row.originalStart case final original?)
                    Text(
                      'Original occurrence ${invitationTimingLabel(original)}',
                    ),
                  TextButton(
                    key: ValueKey('source-counter-${row.proposalId}'),
                    onPressed: _busy ? null : () => _source(row),
                    child: const Text('View proposal source'),
                  ),
                  for (final comment in row.comments) Text(comment),
                  if (row.disposition !=
                      cal.CalendarEventCounterDisposition.pending)
                    Text('Decision ${row.disposition.name}'),
                  if (row.declineState case final state?)
                    Text('Decline delivery ${state.name}'),
                  if (row.disposition ==
                          cal.CalendarEventCounterDisposition.pending ||
                      _pending?.proposalId == row.proposalId)
                    Wrap(
                      children: [
                        if (row.originalStart == null ||
                            row.canAccept ||
                            _pending?.proposalId == row.proposalId &&
                                _pending!.accept)
                          FilledButton(
                            key: ValueKey('accept-counter-${row.proposalId}'),
                            onPressed: _enabled(row, true)
                                ? () => _decide(row, true)
                                : null,
                            child: const Text('Accept and notify'),
                          ),
                        OutlinedButton(
                          key: ValueKey('decline-counter-${row.proposalId}'),
                          onPressed: _enabled(row, false)
                              ? () => _decide(row, false)
                              : null,
                          child: const Text('Decline and notify'),
                        ),
                        TextButton(
                          onPressed: _busy || _pending != null
                              ? null
                              : () => _run(() async {
                                  await _api.dismissEventCounter(
                                    widget.eventId,
                                    row.proposalId,
                                  );
                                  await _read();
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
