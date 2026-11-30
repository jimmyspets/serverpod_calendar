import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'invitation_timing_label.dart';
import 'occurrence_timing_editor.dart';

class AttendeeCounterScreen extends StatefulWidget {
  const AttendeeCounterScreen({
    super.key,
    required this.client,
    required this.id,
  });
  final Client client;
  final cal.UuidValue id;

  @override
  State<AttendeeCounterScreen> createState() => _AttendeeCounterScreenState();
}

class _AttendeeCounterScreenState extends State<AttendeeCounterScreen> {
  final _start = TextEditingController();
  final _end = TextEditingController();
  final _comment = TextEditingController();
  cal.CalendarInvitationView? _invitation;
  cal.CalendarAttendeeCounterReview? _review;
  cal.CalendarAttendeeCounterCommand? _pending;
  bool _busy = true;
  String? _error;

  cal.EndpointCalendarInvitation get _api =>
      widget.client.modules.serverpod_calendar.calendarInvitation;

  @override
  void initState() {
    super.initState();
    _run(_read);
  }

  @override
  void dispose() {
    _start.dispose();
    _end.dispose();
    _comment.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on cal.CalendarException catch (error) {
      if (mounted) {
        setState(() {
          _pending = null;
          if (error.code == cal.CalendarFailureCode.staleRevision) {
            _review = null;
          }
          _error = error.message;
        });
      }
    } on FormatException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) setState(() => _error = 'Could not confirm the operation.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _read() async {
    final invitation = await _api.getInvitation(widget.id);
    final review = await _api.attendeeCounters(widget.id);
    if (!mounted) return;
    final timing = invitation.timing;
    if (_invitation?.revision != invitation.revision &&
        timing != null &&
        _pending == null) {
      final date = timing.kind == cal.CalendarEventTimeKind.date;
      _start.text = occurrenceLabel(timing.start, date: date);
      _end.text = timing.end == null
          ? ''
          : occurrenceLabel(timing.end!, date: date);
    }
    setState(() {
      _invitation = invitation;
      _review = review;
    });
  }

  Future<void> _submit() => _run(() async {
    final invitation = _invitation!;
    final timing = invitation.timing!;
    final date = timing.kind == cal.CalendarEventTimeKind.date;
    _pending ??= cal.CalendarAttendeeCounterCommand(
      invitationId: widget.id,
      expectedInvitationRevision: invitation.revision,
      commandId: const cal.Uuid().v4obj(),
      timing: cal.CalendarEventTiming(
        kind: timing.kind,
        zoneId: timing.zoneId,
        start: parseOccurrenceCivil(_start.text, date: date),
        end: parseOccurrenceCivil(_end.text, date: date),
      ),
      comment: _comment.text.isEmpty ? null : _comment.text,
    );
    await _api.proposeAttendeeCounter(_pending!);
    _pending = null;
    await _read();
  });

  Future<void> _source(cal.UuidValue proposalId) => _run(() async {
    final source = await _api.attendeeCounterSource(widget.id, proposalId);
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Counterproposal source'),
        content: SingleChildScrollView(
          child: SelectableText([source.proposal, ?source.decline].join('\n')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  });

  @override
  Widget build(BuildContext context) {
    final timing = _invitation?.timing;
    final canPropose = timing != null && _review?.canPropose == true;
    final editable = canPropose && _pending == null && !_busy;
    final format = timing?.kind == cal.CalendarEventTimeKind.date
        ? 'YYYY-MM-DD'
        : 'YYYY-MM-DDTHH:MM:SS';
    return Scaffold(
      appBar: AppBar(title: const Text('Invitation counterproposals')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (timing != null)
            Text('Current invitation ${invitationTimingLabel(timing)}'),
          if (_invitation?.originalStart case final original?)
            Text('Original occurrence ${invitationTimingLabel(original)}'),
          if (_busy) const LinearProgressIndicator(),
          if (_error case final error?) Text(error),
          if (canPropose || _pending != null) ...[
            TextField(
              key: const ValueKey('counter-start'),
              controller: _start,
              enabled: editable,
              decoration: InputDecoration(
                labelText: 'Proposed start',
                helperText: format,
              ),
            ),
            TextField(
              key: const ValueKey('counter-end'),
              controller: _end,
              enabled: editable,
              decoration: InputDecoration(
                labelText: 'Proposed end',
                helperText: format,
              ),
            ),
            TextField(
              controller: _comment,
              enabled: editable,
              maxLength: 1024,
              decoration: const InputDecoration(
                labelText: 'Comment to organizer (optional)',
              ),
            ),
            FilledButton(
              key: const ValueKey('send-attendee-counter'),
              onPressed: !_busy ? _submit : null,
              child: Text(
                _pending == null
                    ? 'Send counterproposal'
                    : 'Retry counterproposal',
              ),
            ),
          ],
          TextButton(
            onPressed: _busy ? null : () => _run(_read),
            child: const Text('Reload counterproposals'),
          ),
          for (final proposal
              in _review?.proposals ??
                  const <cal.CalendarAttendeeCounterView>[])
            ListTile(
              title: Text(invitationTimingLabel(proposal.timing)),
              subtitle: Text(
                proposal.declinedAt == null
                    ? 'Delivery ${proposal.state.name}'
                    : 'Declined by organizer',
              ),
              trailing: TextButton(
                onPressed: _busy ? null : () => _source(proposal.proposalId),
                child: const Text('View source'),
              ),
            ),
        ],
      ),
    );
  }
}
