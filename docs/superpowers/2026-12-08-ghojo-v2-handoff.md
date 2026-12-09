# Ghojo v2 handoff (2026-12-08)

Where the Ghojo v2 work stands, for the session that continues it.
This replaces `2026-12-02-ghojo-v2-handoff.md`, which is out of date.

## Read first

1. `CLAUDE.md` (the project's) and `~/.claude/CLAUDE.md`.
2. The memory index for this project
   (`~/.claude/projects/-Users-brian-Dev-ghojo-v2/memory/MEMORY.md`).
   It holds the owner's working rules; read every file it points to.
3. `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`: the design.
4. `docs/superpowers/plans/2026-12-08-ghojo-v2-bmt-first.md`: the
   current plan (provisional). It builds only what `~/Dev/bmt/script/bmt`
   uses first.
5. `docs/superpowers/plans/2026-12-02-ghojo-v2-foundation.md`: the
   older Foundation plan.

## Where things are

* Branch `v2`. Code in `lib-v2/`, tests in `t-v2/`. Nothing pushed.
* Working tree is clean as of commit `e842a63`.
* GitHub's OpenAPI description is in `schema/2026-03-10.json`. Grep
  it; it's about 14 MB.

## How the owner wants to work

The memory files say most of this; the ones that come up most:

* Commit only when told to, then commit without asking. Lines in the
  message stay under 70 characters, ending with the Co-Authored-By
  line.
* Ask one question per message.
* When asked to write code, write it; summarize in a line, don't paste
  code or diffs in chat.
* Do exactly what was asked, literally. Don't reinterpret a request.
  If it's ambiguous, ask one question.
* Smallest change; plainest code.
* Plain blessed objects (Hash::AsObject), no `class` feature.
  Postfix deref. `carp`, never `warn`, in modules. `/a` on a regex only
  with shortcuts like `\d` or `\w`.
* POD sits right above each sub and says what the method does for the
  caller, not how. Copy the layout of the filled-out types (NAME,
  SYNOPSIS, DESCRIPTION, `new`, Fields, Contains, SEE ALSO with a title
  line and an `L<>` under it, SOURCE AVAILABILITY, AUTHOR, COPYRIGHT).
* Tests go in `t-v2/`, fixtures inline (no `__DATA__`). Temp files go in
  the repo's `scratch/`.
* Run plain single shell commands, no `cd &&` chains. `cover`, `prove`,
  `grep`, `tail` and git read commands are allowed without asking.
* When asked to test coverage, run it and paste the per-file table:

  ```
  cover -delete /Users/brian/Dev/ghojo-v2/scratch/cover_db
  HARNESS_PERL_SWITCHES="-MDevel::Cover=-db,/Users/brian/Dev/ghojo-v2/scratch/cover_db,-select,lib-v2/,-ignore,.,-coverage,statement,branch,condition,subroutine" prove -r /Users/brian/Dev/ghojo-v2/t-v2/
  cover -report text /Users/brian/Dev/ghojo-v2/scratch/cover_db
  ```

  Coverage only counts modules the tests load, not the many stubs.

## What's done

* `Ghojo::Type::Base`: `new` filters keys through `_accepts` (carping
  about others), builds `_user_fields`, `_repository_fields`, and
  `_datetime_fields`, then returns nothing unless `_validate` passes.
  It defines `CARP_TRACE` because Hash::AsObject answers every method;
  the POD coverage test treats `CARP_TRACE` as private.
* `Ghojo::Type::Value::DateTime`: holds only a Time::Moment (`moment`).
  Constructors `new( $string )`, `new_from_now`, `new_from_now_utc`,
  `new_from_moment`. Output `as_utc_string`, `as_utc_ms_string`,
  `as_offset_string`, `as_offset_ms_string`.
* `Ghojo::Type::Value::Color`: members `hex` and `name`, each stored
  only when valid. `new( HASH_REF )`, `new_from_hex` (a leading `#` is
  fine), `new_from_name` (lowercase or uppercase), `color_names`,
  `color_map` (our own Primer hex values; GitHub publishes none),
  `as_hex` and `as_name` (each carps when its member is missing).
* Filled-out types: Label, Environment, Commit, Workflow,
  Workflow::Run (builds its sub-types), Workflow::Reference, Language,
  Owner, RateLimit.
* RateLimit covers both `rate-limit-overview` and `rate-limit`; `rate`
  and each budget in `resources` become RateLimit objects. `rate` is
  kept though the schema dropped it, because GitHub still sends it.
  `reset` stays epoch seconds.
* Result classes: `is_abstract` is `! is_concrete`; Success and
  Failure are concrete.
* Error classes: Base and all ten subclasses have POD.
* `t-v2/pod.t` and `t-v2/pod_coverage.t` pass. All of `t-v2/` passes
  (16 files).

## Next

Continue the bmt-first plan: fill out the remaining types bmt needs and
then the operations in its table. Ask the owner which piece is next.

## Loose ends

* `Ghojo::Error::NotLoaded` has no `field` accessor yet, though the
  design mentions one.
* The remaining Value types (Diff, HTML, Markdown, Patch, Raw) are
  stubs. The owner discussed giving all Value types one interface but
  hasn't decided it.
