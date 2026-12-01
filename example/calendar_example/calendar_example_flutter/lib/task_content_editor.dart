import 'package:material_ui/material_ui.dart';
import 'package:serverpod_calendar_client/serverpod_calendar_client.dart'
    as cal;

class TaskContentEditor extends StatefulWidget {
  const TaskContentEditor({
    super.key,
    required this.occurrence,
    this.anchorLabel,
  });
  final cal.CalendarTaskOccurrence occurrence;
  final String? anchorLabel;
  bool get future => anchorLabel != null;
  @override
  State<TaskContentEditor> createState() => _TaskContentEditorState();
}

class _TaskContentEditorState extends State<TaskContentEditor> {
  final _actions = {
    for (final f in cal.CalendarTaskContentField.values) f: 'keep',
  };
  late final Map<cal.CalendarTaskContentField, TextEditingController> _values;
  String? _error;
  @override
  void initState() {
    super.initState();
    final c = widget.occurrence.content;
    _values = {
      cal.CalendarTaskContentField.summary: TextEditingController(
        text: c?.summary ?? '',
      ),
      cal.CalendarTaskContentField.description: TextEditingController(
        text: c?.description ?? '',
      ),
      cal.CalendarTaskContentField.location: TextEditingController(
        text: c?.location ?? '',
      ),
      cal.CalendarTaskContentField.priority: TextEditingController(
        text: c?.priority?.toString() ?? '0',
      ),
    };
  }

  @override
  void dispose() {
    for (final c in _values.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    try {
      final changes = <cal.CalendarTaskOccurrenceContentChange>[];
      final futureChanges = <cal.CalendarTaskFutureContentChange>[];
      for (final field in cal.CalendarTaskContentField.values) {
        final selected = _actions[field]!;
        if (selected == 'keep') continue;
        final set = selected == 'setValue';
        final text = set && field != cal.CalendarTaskContentField.priority
            ? _values[field]!.text
            : null;
        if (text?.isEmpty ?? false) {
          throw const FormatException('Use Clear value for empty text.');
        }
        final priority = set && field == cal.CalendarTaskContentField.priority
            ? int.parse(_values[field]!.text)
            : null;
        if (widget.future) {
          futureChanges.add(
            cal.CalendarTaskFutureContentChange(
              field: field,
              action: cal.CalendarTaskFutureContentAction.values.byName(
                selected,
              ),
              text: text,
              priority: priority,
            ),
          );
        } else {
          changes.add(
            cal.CalendarTaskOccurrenceContentChange(
              field: field,
              action: cal.CalendarTaskContentAction.values.byName(selected),
              text: text,
              priority: priority,
            ),
          );
        }
      }
      if (changes.isEmpty && futureChanges.isEmpty) {
        throw const FormatException('Select at least one field action.');
      }
      if (widget.future) {
        Navigator.of(context).pop(futureChanges);
      } else {
        Navigator.of(context).pop(changes);
      }
    } on FormatException catch (e) {
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.future
          ? 'Edit future occurrence content'
          : 'Edit this task occurrence',
    ),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.future
                ? 'Selected fields apply from this original onward. Single-occurrence values take precedence. Remove a rule to resume the previous rule or the master value.'
                : 'Only selected fields change. Follow series resumes the applicable future rule or master value. Progress and history stay unchanged.',
          ),
          if (widget.future) Text('From original ${widget.anchorLabel}'),
          if (_error != null)
            Text(_error!, key: const Key('task-content-input-error')),
          for (final field in cal.CalendarTaskContentField.values) ...[
            Text(field.name),
            DropdownButton<String>(
              key: ValueKey('task-content-action-${field.name}'),
              value: _actions[field],
              items: [
                const DropdownMenuItem(value: 'keep', child: Text('No change')),
                if (!widget.future || !widget.occurrence.cancelledByCutoff) ...[
                  const DropdownMenuItem(
                    value: 'setValue',
                    child: Text('Set own value'),
                  ),
                  const DropdownMenuItem(
                    value: 'clearValue',
                    child: Text('Clear value'),
                  ),
                  if (widget.future)
                    const DropdownMenuItem(
                      value: 'followMaster',
                      child: Text('Follow master'),
                    )
                  else
                    const DropdownMenuItem(
                      value: 'inheritSeries',
                      child: Text('Follow series'),
                    ),
                ],
                if (widget.future)
                  const DropdownMenuItem(
                    value: 'removeRule',
                    child: Text('Remove rule at this original'),
                  ),
              ],
              onChanged: (v) => setState(() => _actions[field] = v!),
            ),
            if (_actions[field] == 'setValue')
              TextField(
                key: ValueKey('task-content-value-${field.name}'),
                controller: _values[field],
                maxLines: field == cal.CalendarTaskContentField.description
                    ? 3
                    : 1,
                decoration: InputDecoration(
                  labelText: field == cal.CalendarTaskContentField.priority
                      ? 'Priority (0–9)'
                      : field.name,
                ),
              ),
          ],
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      FilledButton(
        key: const Key('task-content-save'),
        onPressed: _save,
        child: const Text('Save selected fields'),
      ),
    ],
  );
}
