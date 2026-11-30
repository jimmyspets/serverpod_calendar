import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'invitation_timing_label.dart';
import 'occurrence_timing_editor.dart';

class OrganizerAddScreen extends StatefulWidget {
  const OrganizerAddScreen({
    super.key,
    required this.client,
    required this.event,
  });
  final Client client;
  final cal.CalendarEventView event;

  @override
  State<OrganizerAddScreen> createState() => _OrganizerAddScreenState();
}

class _OrganizerAddScreenState extends State<OrganizerAddScreen> {
  final _point = TextEditingController();
  cal.CalendarOrganizerAddStatus? _status;
  cal.CalendarOrganizerAddCommand? _pending;
  bool _busy = true;
  String? _error;

  cal.EndpointCalendarEvent get _api =>
      widget.client.modules.serverpod_calendar.calendarEvent;
  cal.CalendarEventTiming get _timing => widget.event.timing!;
  bool get _date => _timing.kind == cal.CalendarEventTimeKind.date;

  @override
  void initState() {
    super.initState();
    _point.text = occurrenceLabel(_timing.start, date: _date);
    _run(_read);
  }

  @override
  void dispose() {
    _point.dispose();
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
          _error = error.message;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error is FormatException
              ? error.message
              : 'Could not confirm the operation.',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _read() async {
    final status = await _api.organizerAddStatus(widget.event.id);
    if (mounted) setState(() => _status = status);
  }

  Future<void> _send() => _run(() async {
    final status = _status!;
    _pending ??= cal.CalendarOrganizerAddCommand(
      eventId: widget.event.id,
      expectedRevision: status.eventRevision,
      basisId: status.basisId,
      generation: status.generation,
      commandId: const cal.Uuid().v4obj(),
      original: cal.CalendarEventTiming(
        kind: _timing.kind,
        zoneId: _timing.zoneId,
        start: parseOccurrenceCivil(_point.text, date: _date),
      ),
    );
    await _api.addOccurrenceAndNotify(_pending!);
    _pending = null;
    await _read();
  });

  @override
  Widget build(BuildContext context) {
    final active = _status?.activeOriginal;
    final canAdd = _status?.canAdd == true;
    return Scaffold(
      appBar: AppBar(title: const Text('Add occurrence')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_busy) const LinearProgressIndicator(),
          if (_error != null) Text(_error!),
          if (active != null) ...[
            Text(
              'Published addition ${invitationTimingLabel(active)}',
              key: const Key('organizer-add-active'),
            ),
            for (final delivery in _status!.deliveries)
              Text('${delivery.recipientAddress} — ${delivery.state.name}'),
            const Text(
              'After delivery finishes, Save and notify can include this occurrence in a full invitation.',
            ),
          ],
          if (canAdd || _pending != null) ...[
            TextField(
              key: const Key('organizer-add-original'),
              controller: _point,
              enabled: !_busy && _pending == null,
              decoration: InputDecoration(
                labelText: 'New occurrence start',
                helperText: _date ? 'YYYY-MM-DD' : 'YYYY-MM-DDTHH:MM:SS',
              ),
            ),
            FilledButton(
              key: const Key('send-organizer-add'),
              onPressed: _busy ? null : _send,
              child: Text(
                _pending == null
                    ? 'Add occurrence and notify'
                    : 'Retry addition',
              ),
            ),
          ] else if (active == null && _status != null)
            const Text(
              'Publish the current event and wait for delivery to finish before adding an occurrence.',
            ),
          TextButton(
            onPressed: _busy ? null : () => _run(_read),
            child: const Text('Reload addition status'),
          ),
        ],
      ),
    );
  }
}
