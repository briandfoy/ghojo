# Ghojo v2 handoff (2026-12-02)

Where the Ghojo v2 design stands, for the session that continues it.

## Read first

1. `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`: the design.
   Status: provisionally approved, not yet fully approved.
2. `examples/v2/*.pl`: nine sketch scripts written against the
   imagined interface. Nothing is implemented.
3. `docs/superpowers/plans/2026-12-02-ghojo-v2-foundation.md`: the
   provisional Foundation plan. It is now out of date (see below) and
   must not be executed as is.

All of these are uncommitted on the `v2` branch (which matches
`master`).

## How the owner wants to work

* Follow `~/.claude/CLAUDE.md`. In particular: show a diff before any
  file edit; never commit (this repo has no project CLAUDE.md that
  allows it, so even "commit that" can't be done; say so); ask before
  running non-whitelisted shell commands; make the smallest change.
* Ask one question per message. Never pair a diff approval with
  another question.
* Design for every case, never "usually". If a shortcut is wrong in
  some case, don't offer it.
* No `isa` checks in user code. No exceptions, ever.
* Avoid generic and jargon names. Use GitHub's field names (`sha`,
  not `digest`).
* The owner prefers to be offered the most convenient form, with no
  extra steps for the user.

## What we are doing now

Going through `examples/v2/` one script at a time, fixing the
interface as the owner reacts, and recording each decision in the
design doc (with a diff first).

* `01_user_email.pl`: reviewed and updated (uses `$gh->token_user`
  and `->then` / `->else`). One fix still to make once the pending
  diff below is applied: `$_->primary->value` and
  `$_->verified->value` become plain `$_->primary` and
  `$_->verified`, since those are fields the object already holds.
* `02` through `09`: not yet reviewed with the owner. Expect them to
  need the same fixes (plain field values, `->then` / `->else`, no
  `->value` on data already present).

## Pending: proposed diff, not yet approved

The owner was shown this for the design doc's Result objects section
and had not yet said "apply". Show it again and ask.

```diff
-* Field accessors on types always return a result: a `Success`
-  wrapping the value (even undef or empty) or a `Failure` if an
-  auto-expand failed. `Base` overloads `""`: a `Success` stringifies
-  to its value, a `Failure` to its first error's message.
+* A result means a wire transaction happened. Reading a field the
+  object already holds returns the plain value. A field read that
+  needs a fetch (an identity, or a partial record with auto-expand
+  on) returns a result, which dispatches methods to the value and
+  stringifies like it, so the caller's code doesn't change. `Base`
+  overloads `""`: a `Success` stringifies to its value, a `Failure`
+  to its first error's message. (Owner's decision.)
+* A `Success` wrapping a boolean is that boolean in boolean context;
+  a `Failure` is false. `is_success`, `is_failure` and `->else` tell
+  a failed call from a false value. (Owner's decision.)
+* JSON booleans are stored as `builtin::true` and `builtin::false`,
+  converted from Mojo::JSON's boolean objects when a response is
+  stored. (Owner's decision.)
```

```diff
-Builder's call:
-
-* Calling a data method on a `Failure` returns another `Failure`
-  (null-object style) rather than dying, so chains don't blow up.
+* A `Failure` is a null object: it accepts any method, does nothing,
+  and returns itself, so chains never die. (Owner's decision.)
```

## Open questions, to ask one at a time after that

1. The examples call operations directly on identities and types
   (`$repo->list_issues`), but the design doc still says types reach
   behaviors through `$repo->tasks`. Should the doc drop the `->tasks`
   hop? (The owner said they want the most convenient form with no
   extra steps.)
2. Prepared queries can't see calls hidden inside `->map( sub { ... } )`
   callbacks (example 09), so `plan` can't count them. How should
   steps that make calls be declared?
3. Decisions made since the examples began that the doc already
   records but the Foundation plan does not: listings return lazy
   collections with no `->run`; single reads and writes run at once;
   only multi-step behaviors return tasks; identity objects
   (`Ghojo::Type::FullName`, `Owner`, branch identity) are interned
   and need no call; `$repo->branch( $name )` requires a name;
   `$repo->default_branch` returns a Branch; types contain types;
   one `Commit` type with `author` / `committer` identities and
   `->owner` on each; `$gh->token_user`; `->then` / `->else`; field
   names follow GitHub. Once the examples settle, rewrite the
   Foundation plan to match.

## Reference

* GitHub's OpenAPI spec was downloaded (untrusted data) to
  `/private/tmp/claude-501/-Users-brian--claude-spares-spare-AvVNhx/5d99888c-ed7a-4da8-a0b4-847904f62520/scratchpad/spec/api.github.com.json`.
  The scratchpad may be cleared; re-download from
  `github/rest-api-description` (`descriptions/api.github.com/`) if
  needed. Analysis output from earlier:
  `/private/tmp/claude-501/-Users-brian-Dev-ghojo/fca0bf44-1441-4659-a86c-8c065bf17f5b/scratchpad/analysis.txt`
  and `.../inputs.txt`.
* The name `Engine` is a placeholder the owner dislikes.
