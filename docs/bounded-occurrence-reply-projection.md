# Project a finite recurring occurrence REPLY

[ADR 0201](adr/0201-bounded-occurrence-reply-projection.md)
provides `projectIcalendarOccurrenceReplyBatch` in the pure iCalendar
package. It accepts an ordinary recurring REQUEST with current linked
single/range notices and explicit active cutoffs, or a complete REQUEST
bundle. The supported history profiles are separate. Each linked REQUEST
keeps the published attendee address roster. A cancellation can name a
subset that includes the selected attendee.

Supply the exact first original and the terminal original as DATE or
timed values. The recurrence engine applies exclusions and includes
explicit RDATE and PERIOD additions. COUNT must be reached within the
supported horizon. An UNTIL must prove an ending within supported coverage.
DATE, UTC and named-zone originals keep their original identity even when
an instance was moved. The source selection uses an exact single first,
then the latest applicable range, then the master. A still-active
cutoff or single cancellation anywhere in the selected suffix rejects
the entire request.

The result holds the parsed REPLY, its immutable UTF-8 bytes and the
controlling source message and component for every original. It emits
2–64 minimal detached VEVENTs in original order. Each component copies
its own optional SEQUENCE independently, preserves its exact original
and uses the supplied UTC response stamp and choice. A named-zone batch
emits one pinned VTIMEZONE. Input packets share 256 KiB, component and
zone limits and one recurrence work budget. The REPLY uses the existing
32 KiB limit. Source currentness, historical restoration proof, recipient
authority, persistence and delivery remain with the eventual caller.

## Validation

- The ten projection tests passed on VM and Chrome. They cover DATE, UTC and
  named-zone recurrence, exact original and source versions, cancellations,
  roster mismatch, finite exhaustion and packet, target and work limits.
- The complete core (540 per platform), iCalendar (659 per platform)
  and calendar module unit suites (820 VM and 31 Chrome) passed.
- The serial example database and MIME suites passed 169 scalar response
  cases across non-recurring, ordinary recurring, bundled and detached
  paths. Workspace analysis and formatting passed.
- GitHub Actions remains paused at the maintainer's request. Hosted
  validation is pending.
