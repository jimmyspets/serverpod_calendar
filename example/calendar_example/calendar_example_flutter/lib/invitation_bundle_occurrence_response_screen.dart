import 'package:calendar_example_client/calendar_example_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

import 'invitation_response_screen.dart';
import 'invitation_timing_label.dart';

class InvitationBundleOccurrenceResponseScreen extends StatefulWidget {
  const InvitationBundleOccurrenceResponseScreen({
    super.key,
    required this.client,
    required this.id,
    this.recurring = false,
    this.suffix = false,
  });
  final Client client;
  final cal.UuidValue id;
  final bool recurring;
  final bool suffix;
  @override
  State<InvitationBundleOccurrenceResponseScreen> createState() =>
      _SelectorState();
}

class _SelectorState extends State<InvitationBundleOccurrenceResponseScreen> {
  final _date = TextEditingController(),
      _time = TextEditingController(),
      _zone = TextEditingController(),
      _lastDate = TextEditingController(),
      _lastTime = TextEditingController();
  cal.CalendarEventTimeKind _kind = cal.CalendarEventTimeKind.utc;
  cal.CalendarInvitationBundleOccurrenceResponseView? _view;
  cal.CalendarInvitationRecurringOccurrenceResponseView? _recurringView;
  cal.CalendarEventTiming? _original;
  cal.CalendarEventTiming? _lastOriginal;
  cal.CalendarInvitationSuffixResponsePreview? _suffixView;
  cal.CalendarInvitationSuffixResponseRequest? _pendingSuffix;
  cal.CalendarInvitationSuffixResponseReceipt? _suffixReceipt;
  String? _error;
  bool _busy = true;
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _date.dispose();
    _time.dispose();
    _zone.dispose();
    _lastDate.dispose();
    _lastTime.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (e) {
      if (mounted) {
        setState(
          () => _error = e is cal.CalendarException
              ? e.message
              : 'Enter a valid original date and whole-second time.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _load() => _run(() async {
    final invitation = await widget
        .client
        .modules
        .serverpod_calendar
        .calendarInvitation
        .getInvitation(widget.id);
    final timing = invitation.originalStart ?? invitation.timing;
    if (mounted && timing != null) {
      String two(int n) => n.toString().padLeft(2, '0');
      final c = timing.start;
      _date.text =
          '${c.year.toString().padLeft(4, '0')}-${two(c.month)}-${two(c.day)}';
      _time.text = '${two(c.hour)}:${two(c.minute)}:${two(c.second)}';
      _lastDate.text = _date.text;
      _lastTime.text = _time.text;
      _zone.text = timing.zoneId ?? '';
      setState(() => _kind = timing.kind);
    }
  });
  void _changed() {
    setState(() {
      _view = null;
      _recurringView = null;
      _original = null;
      _lastOriginal = null;
      _suffixView = null;
      _suffixReceipt = null;
      _error = null;
    });
  }

  cal.CalendarEventTiming _point(String dateText, String timeText) {
    final date = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$')
        .firstMatch(dateText.trim());
    final time = RegExp(r'^(\d{2}):(\d{2}):(\d{2})$')
        .firstMatch(timeText.trim());
    if (date == null ||
        _kind != cal.CalendarEventTimeKind.date && time == null) {
      throw const FormatException();
    }
    return cal.CalendarEventTiming(
      kind: _kind,
      zoneId: _kind == cal.CalendarEventTimeKind.zoned ? _zone.text : null,
      start: cal.CalendarEventCivil(
        year: int.parse(date[1]!),
        month: int.parse(date[2]!),
        day: int.parse(date[3]!),
        hour: _kind == cal.CalendarEventTimeKind.date
            ? 0
            : int.parse(time![1]!),
        minute: _kind == cal.CalendarEventTimeKind.date
            ? 0
            : int.parse(time![2]!),
        second: _kind == cal.CalendarEventTimeKind.date
            ? 0
            : int.parse(time![3]!),
      ),
    );
  }

  Future<void> _check() => _run(() async {
    final original = _point(_date.text, _time.text);
    final api = widget.client.modules.serverpod_calendar.calendarInvitation;
    if (widget.suffix) {
      final last = _point(_lastDate.text, _lastTime.text);
      final preview = await api.occurrenceSuffixResponse(
        widget.id,
        original,
        last,
      );
      if (mounted) {
        setState(() {
          _original = original;
          _lastOriginal = last;
          _suffixView = preview;
          _suffixReceipt = null;
        });
      }
      return;
    }
    final view = widget.recurring
        ? null
        : await api.bundleOccurrenceResponse(widget.id, original);
    final recurringView = widget.recurring
        ? await api.recurringOccurrenceResponse(widget.id, original)
        : null;
    if (mounted) {
      setState(() {
        _original = original;
        _view = view;
        _recurringView = recurringView;
      });
    }
  });

  Future<void> _chooseSuffix(
    cal.CalendarInvitationResponseChoice choice,
  ) async {
    final preview = _suffixView!;
    final label = switch (choice) {
      cal.CalendarInvitationResponseChoice.accepted => 'Accept',
      cal.CalendarInvitationResponseChoice.tentative => 'Tentative',
      cal.CalendarInvitationResponseChoice.declined => 'Decline',
    };
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Send $label response?'),
        content: Text(
          'This sends one reply for the ${preview.targets.length} listed occurrences.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Back'),
          ),
          FilledButton(
            key: const Key('suffix-response-confirm'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Send reply'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    _pendingSuffix = cal.CalendarInvitationSuffixResponseRequest(
      commandId: const cal.Uuid().v4obj(),
      invitationId: preview.invitationId,
      expectedInvitationRevision: preview.invitationRevision,
      sourceId: preview.sourceId,
      evidenceId: preview.evidenceId,
      evidenceRevision: preview.evidenceRevision,
      evidenceDigest: preview.evidenceDigest,
      firstOriginal: _original!,
      lastOriginal: _lastOriginal!,
      expectedRevisions: preview.targets
          .map((t) => t.current.revision)
          .toList(),
      choice: choice,
    );
    await _sendSuffix();
  }

  Future<void> _sendSuffix() => _run(() async {
    final receipt = await widget
        .client
        .modules
        .serverpod_calendar
        .calendarInvitation
        .sendOccurrenceSuffixResponse(_pendingSuffix!);
    if (mounted) {
      setState(() {
        _pendingSuffix = null;
        _suffixReceipt = receipt;
      });
    }
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        widget.suffix
            ? 'Reply to future occurrences'
            : 'Select an original occurrence',
      ),
    ),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (_busy) const LinearProgressIndicator(),
        Text(
          widget.suffix
              ? 'Enter the first original start and the last original start in the series, before any moves.'
              : 'Enter the original start, before any move. An occurrence need not have its own exception component. Checking selects no participation response and changes no calendar.',
        ),
        DropdownButton<cal.CalendarEventTimeKind>(
          key: const Key('bundle-occurrence-kind'),
          value: _kind,
          items: [
            for (final kind in cal.CalendarEventTimeKind.values)
              DropdownMenuItem(value: kind, child: Text(kind.name)),
          ],
          onChanged: _busy || _pendingSuffix != null
              ? null
              : (kind) {
                  if (kind != null) {
                    setState(() => _kind = kind);
                    _changed();
                  }
                },
        ),
        TextField(
          key: const Key('bundle-occurrence-date'),
          controller: _date,
          enabled: !_busy && _pendingSuffix == null,
          decoration: const InputDecoration(
            labelText: 'Original date (YYYY-MM-DD)',
          ),
          onChanged: (_) => _changed(),
        ),
        if (_kind != cal.CalendarEventTimeKind.date)
          TextField(
            key: const Key('bundle-occurrence-time'),
            controller: _time,
            enabled: !_busy && _pendingSuffix == null,
            decoration: const InputDecoration(
              labelText: 'Original civil time (HH:MM:SS)',
            ),
            onChanged: (_) => _changed(),
          ),
        if (_kind == cal.CalendarEventTimeKind.zoned)
          TextField(
            key: const Key('bundle-occurrence-zone'),
            controller: _zone,
            enabled: !_busy && _pendingSuffix == null,
            decoration: const InputDecoration(
              labelText: 'Exact source timezone',
            ),
            onChanged: (_) => _changed(),
          ),
        if (_error != null)
          Text(_error!, key: const Key('bundle-occurrence-error')),
        if (widget.suffix) ...[
          TextField(
            key: const Key('suffix-response-last-date'),
            controller: _lastDate,
            enabled: !_busy && _pendingSuffix == null,
            decoration: const InputDecoration(
              labelText: 'Last original date (YYYY-MM-DD)',
            ),
            onChanged: (_) => _changed(),
          ),
          if (_kind != cal.CalendarEventTimeKind.date)
            TextField(
              key: const Key('suffix-response-last-time'),
              controller: _lastTime,
              enabled: !_busy && _pendingSuffix == null,
              decoration: const InputDecoration(
                labelText: 'Last original civil time (HH:MM:SS)',
              ),
              onChanged: (_) => _changed(),
            ),
        ],
        FilledButton(
          key: const Key('bundle-occurrence-check'),
          onPressed: _busy || _pendingSuffix != null ? null : _check,
          child: Text(
            widget.suffix ? 'Preview occurrences' : 'Validate original',
          ),
        ),
        if (_suffixView case final preview?) ...[
          for (final (index, target) in preview.targets.indexed)
            ListTile(
              key: ValueKey('suffix-response-target-$index'),
              title: Text(invitationTimingLabel(target.current.originalStart!)),
              subtitle: Text(
                'Invitation SEQUENCE ${target.version.sequence?.toString() ?? 'omitted'}',
              ),
            ),
          if (_suffixReceipt == null && _pendingSuffix == null)
            for (final choice in cal.CalendarInvitationResponseChoice.values)
              TextButton(
                key: ValueKey('suffix-response-${choice.name}'),
                onPressed: _busy ? null : () => _chooseSuffix(choice),
                child: Text(switch (choice) {
                  cal.CalendarInvitationResponseChoice.accepted =>
                    'Accept occurrences',
                  cal.CalendarInvitationResponseChoice.tentative =>
                    'Tentative for occurrences',
                  cal.CalendarInvitationResponseChoice.declined =>
                    'Decline occurrences',
                }),
              ),
          if (_suffixReceipt != null)
            Text(
              'Reply queued for ${_suffixReceipt!.targets.length} occurrences',
              key: const Key('suffix-response-queued'),
            ),
          if (_pendingSuffix != null)
            TextButton(
              onPressed: _busy ? null : _sendSuffix,
              child: const Text('Retry same reply'),
            ),
        ],
        if (_original != null && (_view != null || _recurringView != null)) ...[
          Text(
            invitationTimingLabel(_original!),
            key: const Key('bundle-occurrence-original'),
          ),
          if ((_recurringView?.componentVersion ?? _view?.componentVersion)
              case final component?)
            Text(
              'Effective invitation SEQUENCE: ${component.sequence?.toString() ?? 'omitted'}',
              key: const Key('bundle-occurrence-version'),
            ),
          TextButton(
            key: const Key('bundle-occurrence-open'),
            onPressed: _busy
                ? null
                : () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => InvitationResponseScreen(
                        client: widget.client,
                        id: widget.id,
                        bundleOriginal: widget.recurring ? null : _original!,
                        recurringOriginal: widget.recurring ? _original! : null,
                      ),
                    ),
                  ),
            child: const Text('Occurrence response / activity'),
          ),
        ],
      ],
    ),
  );
}
