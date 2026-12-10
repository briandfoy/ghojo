# Questions and notes: values-owner session (2026-12-09)

Task: fill out the Value types Diff, HTML, Markdown, Patch, and Raw,
finish `Ghojo::Type::Owner`, and write a test for each Value type.
Nothing was run except `podchecker` (all files OK). Nothing committed.

## 1. Open questions, and the call I made meanwhile

* **One interface for the body Value types.** The brief suggested
  `new( $string )`, but the saved rule says every type's `new` is
  `new( HASH_REF )`. I followed the rule and copied `Value::Color`'s
  shape instead, the same for all five:
  * `new( { content => STRING } )`, through `Ghojo::Type::Base`.
  * `new_from_string( STRING )`, the same as
    `new( { content => STRING } )` (like Color's `new_from_hex`).
  * One field, `content`.
  * `_validate` warns and returns the empty list when `content` is
    missing, `undef`, or a reference. The empty string is fine (an empty
    diff, an empty file).
  Is that the interface you want? Alternatives: name the field `text`
  or `body` (I chose `content` because Raw may hold bytes, not text,
  and GitHub uses `content` for file contents); add an `as_string`
  method; or overload `""`.
* **Shared parent?** The five modules have the same code
  (`_accepts`, `_validate`, `new_from_string`), differing only in the
  word in the warnings. A parent such as `Ghojo::Type::Value::Body`
  would remove the copies. I kept five plain copies because a parent
  is part of the interface you haven't decided.
* **DateTime doesn't follow `new( HASH_REF )`.** `Value::DateTime`
  takes `new( STRING )`. If the body types are right, DateTime might
  change to `new( { moment => ... } )` plus `new_from_string`. I left
  it alone (not my file).
* **Raw and encoding.** Raw keeps whatever bytes it gets and decodes
  nothing. Should the engine hand it bytes or characters? I documented
  it as "may be bytes rather than characters".
* **Markdown direction.** No endpoint sends Markdown as a body; it's
  what you send to `markdown/render-raw` (`text/plain` or
  `text/x-markdown`). I described it that way.
* **Owner.** It accepts only `login`. I filled out the POD (SYNOPSIS,
  DESCRIPTION, `new`, SEE ALSO). There is no API schema for an owner
  alone, so the DESCRIPTION says so instead of a schema list. No
  `Contains` section, since it holds no other types.

## 2. Skipped, and why

* No tests run (told not to). Nothing compiled with `perl -c` either
  (told not to run perl).
* `t-v2/types/owner.t` already exists and still uses parentheses on its
  Test::More calls. Its checks still fit Owner, so I left it as is.
* `lib-v2/Ghojo/Type/User.pm` still has a `__DATA__` section. Not my
  file; noting it.
* `Ghojo::Type::Base->new` dies (strict refs) if handed a string
  instead of a hash reference, so `Diff->new( $string )` dies rather
  than warning. Base is shared, so I didn't touch it.

## 3. Changes I'd want in shared files

* `lib-v2/Ghojo/Type/Base.pm`: maybe check that the argument to `new`
  is a hash reference and carp, returning the empty list, instead of
  dying.
* The engine: once it handles non-JSON media types, wrap a
  `application/vnd.github.diff` body in `Ghojo::Type::Value::Diff`,
  `.patch` in `Patch`, `.raw` in `Raw`, and `text/html` (and
  `application/vnd.github.html`) in `HTML`, through `new_from_string`.

## 4. Ghojo.pm POD and Ghojo::Plumbing section

None: these types have no endpoints of their own, and I wrote no
plumbing.

## 5. Files created or changed

* Changed: `lib-v2/Ghojo/Type/Value/Diff.pm`, `Patch.pm`, `Raw.pm`,
  `HTML.pm`, `Markdown.pm` (stubs filled out)
* Changed: `lib-v2/Ghojo/Type/Owner.pm` (POD finished)
* Created: `t-v2/types/value/diff.t`, `patch.t`, `raw.t`, `html.t`,
  `markdown.t`
* Created: `docs/superpowers/questions/values-owner.md` (this file)
