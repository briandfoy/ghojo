# Ghojo v2 Foundation Implementation Plan

Status: provisional, not yet fully approved (2026-12-02)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the network-free core of Ghojo v2 that every later plan
depends on: errors, results, the type base, the lazy collection, and a
bare `Ghojo` object.

**Architecture:** Plain blessed objects with read-only interfaces.
Results and errors are two separate families, each with a `Base` that
defines every method's default answer. Types are pure data with a weak
reference back to their `Ghojo`. The collection is lazy, pulls pages
from a promise-returning source, and stops at a cap. Nothing here talks
to GitHub; methods that will need the request layer call a small
interface on `Ghojo` that this plan stubs and the Engine plan fills in.

**Tech Stack:** Perl v5.40, Mojolicious 9 (`Mojo::Collection`,
`Mojo::Promise`, `Mojo::Log`), core modules, `Test::More`.

**Spec:** `docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`

This is plan 1 of 4: Foundation, Generator, Engine (name to be
replaced), Tasks and queries.

## Global Constraints

* Perl v5.40 or later; every file starts with `use v5.40;`.
* Built around Mojolicious. Otherwise core modules only.
* Never use the `class` feature. Plain blessed objects.
* No exceptions, ever: Ghojo's own code never dies; it returns a
  result object. A user's own callback that dies passes through.
* Read-only by interface (no setters): results, errors, types.
* The logger is swappable: any object with `trace`, `debug`, `info`,
  `warn`, `error`, `fatal`, passed to `new`. Default is `Mojo::Log`.
* Avoid generic names.
* Owner's CLAUDE.md: never commit unless the owner says so. Where a
  task ends, stop and ask whether to commit.
* Tests use `Test::More` with subtests, tabs for indentation, and are
  listed in `t/test_manifest` (the build uses `Test::Manifest`).

## Review Focus

1. A `Success` wrapping a false-ish value (`0`, `''`, an empty array)
   must still be true. Test in Task 3.
2. Calling a method the wrapped value doesn't have must return a
   `Failure`, never die. Test in Task 3.
3. A cap that falls exactly on a page boundary: `truncated` is true
   only if the source says more items exist. Test in Task 5.
4. A type whose `Ghojo` has gone away (weak reference now undef):
   `expand` returns a `Failure`, never dies. Test in Task 4.
5. A `Failure` constructed with no errors still has one
   (`Unclassified`), so `->errors` on a failure is never empty. Test
   in Task 3.

---

### Task 1: Clear v1 code and set up the v2 build

v2 starts over, reusing ideas only. v1 stays in git history and on
`master`.

**Files:**
- Delete: everything under `lib/`, `t/` except `t/pod.t` and
  `t/.gitignore`, plus `generate_classes.pl`, `GitHub-API.csv`,
  `api_stuff/`, `scratch/`
- Keep: `examples/` (reference for which porcelain to write first)
- Modify: `Makefile.PL`, `t/test_manifest`
- Create: `lib/Ghojo.pm` (version and POD only), `t/load.t`

**Interfaces:**
- Produces: `$Ghojo::VERSION = '2.000_001'`

- [ ] **Step 1: Confirm with the owner before deleting.** List the
  paths above and wait for a yes. Then remove them with `git rm -r`.
- [ ] **Step 2: Update `Makefile.PL`**: `MIN_PERL_VERSION` to
  `'5.040'`; `PREREQ_PM` to `Mojolicious => '9.0'` and
  `IO::Socket::SSL => '0'` only (drop `Hash::AsObject`,
  `Log::Log4perl`, and the separate `Mojo::*` entries).
- [ ] **Step 3: Write the failing test** `t/load.t`:

```perl
use v5.40;
use Test::More 1;

my @classes = qw(Ghojo);
foreach my $class ( @classes ) {
	use_ok( $class ) or BAIL_OUT( "$class did not compile" );
	}
ok( defined $Ghojo::VERSION, 'Ghojo has a version' );

done_testing();
```

  Later tasks append their classes to `@classes`.
- [ ] **Step 4: Set `t/test_manifest`** to `load.t` and `pod.t`.
- [ ] **Step 5: Run** `prove -l t/load.t` and see it fail.
- [ ] **Step 6: Create `lib/Ghojo.pm`** with `package Ghojo;`,
  `our $VERSION = '2.000_001';`, and POD with NAME
  ("Ghojo - a Mojo-based interface to the GitHub REST API").
- [ ] **Step 7: Run** `perl Makefile.PL && make test`. Expected: PASS.
- [ ] **Step 8: Stop and ask the owner whether to commit.**

### Task 2: Error objects

**Files:**
- Create: `lib/Ghojo/Error/Base.pm` and one file per kind in
  `lib/Ghojo/Error/`: `NotFound.pm`, `NeedsAuth.pm`, `MissingScope.pm`,
  `RateLimited.pm`, `Validation.pm`, `Mismatch.pm`, `ServerError.pm`,
  `NotLoaded.pm`, `UnknownMethod.pm`, `Unclassified.pm`
- Test: `t/error.t`

**Interfaces:**
- Produces:
  - `Ghojo::Error::<Kind>->new( %args )` returns the error object.
    Common args: `message` (string; default `'Unknown error'`),
    `status` (HTTP status or undef), `details` (hashref; default `{}`).
  - Accessors (read-only): `message`, `status`, `details`, `kind`
    (the last part of the class name, e.g. `'RateLimited'`).
  - Stringifies to `message` (`""` overload, `fallback => 1`).
  - Kind-specific accessors: `RateLimited`: `next_allowed` (epoch
    seconds), `resource` (`'core'`, `'search'`, ...);
    `MissingScope`: `required`, `has` (arrayrefs); `Validation`:
    `field`; `Mismatch`: `expected`, `got` (strings); `NotLoaded`:
    `field`; `UnknownMethod`: `method`.

`UnknownMethod` is an addition to the spec's list (the spec lets the
builder choose kinds): it covers "programmer errors come back as
error results" for method calls.

- [ ] **Step 1: Write the failing test** `t/error.t`:

```perl
use v5.40;
use Test::More 1;

my @kinds = qw(NotFound NeedsAuth MissingScope RateLimited Validation
	Mismatch ServerError NotLoaded UnknownMethod Unclassified);

subtest 'every kind isa Base and knows its kind' => sub {
	foreach my $kind ( @kinds ) {
		my $class = "Ghojo::Error::$kind";
		use_ok( $class );
		my $e = $class->new( message => "m $kind" );
		isa_ok( $e, 'Ghojo::Error::Base' );
		is( $e->kind, $kind, "kind for $kind" );
		is( "$e", "m $kind", "$kind stringifies to its message" );
		}
	};

subtest 'defaults' => sub {
	my $e = Ghojo::Error::Unclassified->new;
	is( $e->message, 'Unknown error' );
	is_deeply( $e->details, {} );
	ok( ! defined $e->status );
	};

subtest 'rate limited carries next_allowed' => sub {
	my $e = Ghojo::Error::RateLimited->new( next_allowed => 1764720000, resource => 'core' );
	is( $e->next_allowed, 1764720000 );
	is( $e->resource, 'core' );
	};

subtest 'read-only: no setters' => sub {
	my $e = Ghojo::Error::NotFound->new( message => 'a' );
	$e->message( 'b' );
	is( $e->message, 'a', 'accessor ignores arguments' );
	};

done_testing();
```

- [ ] **Step 2: Run** `prove -l t/error.t`. Expected: FAIL (cannot
  locate `Ghojo/Error/NotFound.pm`).
- [ ] **Step 3: Implement `Ghojo::Error::Base`** (hash-based; `new`
  copies known args, never dies) and the kinds as small subclasses
  that add only their own accessors.
- [ ] **Step 4: Run** `prove -l t/error.t`. Expected: PASS.
- [ ] **Step 5: Add** the error classes to `@classes` in `t/load.t`
  and `error.t` to `t/test_manifest`; run `make test`. Expected: PASS.
- [ ] **Step 6: Stop and ask the owner whether to commit.**

### Task 3: Result objects

**Files:**
- Create: `lib/Ghojo/Result/Base.pm`, `lib/Ghojo/Result/Success.pm`,
  `lib/Ghojo/Result/Failure.pm`
- Test: `t/result.t`

**Interfaces:**
- Consumes: `Ghojo::Error::*` (Task 2).
- Produces:
  - `Ghojo::Result::Success->new( value => $thing, %extras )`
  - `Ghojo::Result::Failure->new( errors => [ $error, ... ],
    gathered => [ ... ], %extras )`
  - Methods on both (defaults in `Base`): `is_success` (0),
    `is_failure` (0), `value` (undef), `errors` (a `Mojo::Collection`,
    empty), `has_error( $kind )` (false), `gathered` (empty arrayref),
    `truncated` (0), `extras` (hashref of everything else: request,
    response, state).
  - `Success`: `is_success` 1; `value` the wrapped thing; `truncated`
    asks the value if it `can('truncated')`.
  - `Failure`: `is_failure` 1; `errors` holds its errors (an
    `Unclassified` is added if none were given); `has_error( $kind )`
    true if any error `isa "Ghojo::Error::$kind"`; `gathered` the items
    collected before the failure.
  - Overloads in `Base` only: `bool` calls `is_success`; `%{}` and
    `@{}` reach the wrapped value (`Failure`: `{}` and `gathered`).
  - Acting like the wrapped thing: an unknown method on `Success` is
    called on `value`; if `value` can't do it, the call returns a
    `Failure` with `Ghojo::Error::UnknownMethod`. Any unknown method
    on a `Failure` returns that same `Failure` (null-object). `can`
    reports what the call would reach.

Objects are blessed array refs, not hashes, so the `%{}` overload can
reach the wrapped value instead of the object's own storage. Because
`@{}` is overloaded too, code inside these classes reads its own
slots under `no overloading;`, or it would reach the wrapped value.

- [ ] **Step 1: Write the failing test** `t/result.t`:

```perl
use v5.40;
use Test::More 1;
use Ghojo::Result::Success;
use Ghojo::Result::Failure;
use Ghojo::Error::RateLimited;

package Local::Thing { sub new ($c, %a) { bless {%a}, $c } sub name ($s) { $s->{name} } }

subtest 'success is true, even wrapping false-ish values' => sub {
	foreach my $v ( 0, '', [] ) {
		my $r = Ghojo::Result::Success->new( value => $v );
		ok( $r, 'true' );
		ok( $r->is_success );
		ok( ! $r->is_failure );
		is( $r->errors->size, 0, 'errors is empty' );
		}
	};

subtest 'success acts like what it wraps' => sub {
	my $r = Ghojo::Result::Success->new( value => Local::Thing->new( name => 'ghojo' ) );
	is( $r->name, 'ghojo', 'method reaches through' );
	is( $r->{name}, 'ghojo', 'hash access reaches through' );
	my $list = Ghojo::Result::Success->new( value => [ 1, 2, 3 ] );
	is_deeply( [ @$list ], [ 1, 2, 3 ], 'array deref reaches through' );
	};

subtest 'unknown method on success returns a failure' => sub {
	my $r = Ghojo::Result::Success->new( value => Local::Thing->new )->no_such_method;
	ok( ! $r, 'false' );
	ok( $r->has_error( 'UnknownMethod' ) );
	};

subtest 'failure is false and chains' => sub {
	my $e = Ghojo::Error::RateLimited->new( next_allowed => 1764720000 );
	my $r = Ghojo::Result::Failure->new( errors => [ $e ], gathered => [ 'a', 'b' ] );
	ok( ! $r, 'false' );
	ok( $r->is_failure );
	ok( $r->has_error( 'RateLimited' ) );
	ok( ! $r->has_error( 'NotFound' ) );
	is( $r->errors->first->next_allowed, 1764720000 );
	is_deeply( [ @$r ], [ 'a', 'b' ], 'array deref gives gathered items' );
	is( builtin::refaddr( $r->anything->at_all ), builtin::refaddr( $r ), 'chains return the same failure' );
	};

subtest 'failure with no errors gets Unclassified' => sub {
	my $r = Ghojo::Result::Failure->new;
	is( $r->errors->size, 1 );
	ok( $r->has_error( 'Unclassified' ) );
	};

done_testing();
```

- [ ] **Step 2: Run** `prove -l t/result.t`. Expected: FAIL (cannot
  locate `Ghojo/Result/Success.pm`).
- [ ] **Step 3: Implement** `Base`, `Success`, `Failure` per the
  interface above. `AUTOLOAD` lives in each subclass; `DESTROY` is an
  empty sub.
- [ ] **Step 4: Run** `prove -l t/result.t`. Expected: PASS.
- [ ] **Step 5: Add** the result classes to `t/load.t` and `result.t`
  to `t/test_manifest`; run `make test`. Expected: PASS.
- [ ] **Step 6: Stop and ask the owner whether to commit.**

### Task 4: The type base, Owner, and the Ghojo stub interface

**Files:**
- Create: `lib/Ghojo/Type/Base.pm`, `lib/Ghojo/Type/Owner.pm`
- Modify: `lib/Ghojo.pm`
- Test: `t/type.t`

**Interfaces:**
- Consumes: Results and errors (Tasks 2-3).
- Produces:
  - `Ghojo->new( \%args )`: `logger` (default `Mojo::Log->new(
    level => 'fatal' )`), `auto_expand` (default 1). Returns the
    object, or a `Failure` with `Validation` (field `logger`) if
    `logger` lacks any of the six methods. Accessors `logger`,
    `auto_expand`.
  - Stubbed on `Ghojo`, filled in by the Engine plan:
    `fetch_complete( $type )` and `resolve_owner( $owner )`, each
    returning a `Failure` with `Unclassified` ("not available until
    the request layer exists").
  - `Ghojo::Type::Base->new( ghojo => $gh, data => \%data,
    path => \%path_values, complete => 0|1 )`. Stores a weakened
    `ghojo`. Accessors: `ghojo`, `path`, `is_complete`, `data`
    (a copy).
  - `Ghojo::Type::Base->install_fields( @names )` (class method):
    installs one read-only accessor per field in the calling class.
    The generator's types call this. An accessor returns the field's
    value when present, or when `is_complete` (missing then means
    null, so undef). Otherwise: with `auto_expand` on, it returns the
    field from `->expand` (or that call's `Failure`); with it off, a
    `Failure` with `NotLoaded` (field set).
  - `->expand`: returns `Success` wrapping `$self` if complete (no
    call). Otherwise returns `$ghojo->fetch_complete( $self )`, kept
    in a private slot so later calls reuse it. If the `Ghojo` is gone,
    returns a `Failure` with `Unclassified`.
  - `Ghojo::Type::Owner` isa `Ghojo::Type::Base`; field `login`;
    `->resolve` returns `$ghojo->resolve_owner( $self )`. The
    generator must make `Ghojo::Type::User` and
    `Ghojo::Type::Organization` inherit from `Owner`, and must treat
    `Base` and `Owner` as reserved (never written).

`->tasks` is not in this plan; the Tasks and queries plan adds it.

- [ ] **Step 1: Write the failing test** `t/type.t`:

```perl
use v5.40;
use Test::More 1;
use Ghojo;
use Ghojo::Type::Owner;

package Local::Type::Label {
	use parent -norequire, 'Ghojo::Type::Base';
	__PACKAGE__->install_fields( qw(name color description) );
	}

my $gh = Ghojo->new( {} );

subtest 'present fields' => sub {
	my $t = Local::Type::Label->new( ghojo => $gh, data => { name => 'bug' }, path => { owner => 'o', repo => 'r' } );
	is( $t->name, 'bug' );
	is_deeply( $t->path, { owner => 'o', repo => 'r' } );
	};

subtest 'complete type: missing field is undef' => sub {
	my $t = Local::Type::Label->new( ghojo => $gh, data => { name => 'bug' }, complete => 1 );
	ok( ! defined $t->color );
	ok( $t->expand, 'expand on complete is a success' );
	is( $t->expand->value, $t, 'and is the same object' );
	};

subtest 'partial type, auto_expand off' => sub {
	my $quiet = Ghojo->new( { auto_expand => 0 } );
	my $t = Local::Type::Label->new( ghojo => $quiet, data => { name => 'bug' } );
	my $r = $t->color;
	ok( ! $r );
	ok( $r->has_error( 'NotLoaded' ) );
	is( $r->errors->first->field, 'color' );
	};

subtest 'ghojo gone: expand fails, no die' => sub {
	my $t = do {
		my $temp = Ghojo->new( {} );
		Local::Type::Label->new( ghojo => $temp, data => { name => 'bug' } );
		};
	my $r = $t->expand;
	ok( ! $r );
	ok( $r->has_error( 'Unclassified' ) );
	};

subtest 'bad logger is a failure from new' => sub {
	my $r = Ghojo->new( { logger => bless {}, 'Local::NoLog' } );
	ok( ! $r );
	ok( $r->has_error( 'Validation' ) );
	};

subtest 'owner' => sub {
	my $o = Ghojo::Type::Owner->new( ghojo => $gh, data => { login => 'briandfoy' } );
	is( $o->login, 'briandfoy' );
	ok( ! $o->resolve, 'resolve is stubbed until the request layer' );
	};

done_testing();
```

- [ ] **Step 2: Run** `prove -l t/type.t`. Expected: FAIL (cannot
  locate `Ghojo/Type/Owner.pm`).
- [ ] **Step 3: Implement** `Ghojo::new`, the two stubs, and the
  accessors in `lib/Ghojo.pm`; then `Ghojo::Type::Base` and
  `Ghojo::Type::Owner`. Use `builtin::weaken` for the `ghojo` slot.
- [ ] **Step 4: Run** `prove -l t/type.t`. Expected: PASS.
- [ ] **Step 5: Add** the type classes to `t/load.t` and `type.t` to
  `t/test_manifest`; run `make test`. Expected: PASS.
- [ ] **Step 6: Stop and ask the owner whether to commit.**

### Task 5: The lazy collection

**Files:**
- Create: `lib/Ghojo/Collection.pm`
- Test: `t/collection.t`

**Interfaces:**
- Consumes: Results and errors (Tasks 2-3), `Mojo::Promise`,
  `Mojo::Collection`.
- Produces:
  - `Ghojo::Collection->new( source => $code, cap => $n )`. `cap`
    defaults to 1000 (v1's limit); `cap => undef` means no cap.
  - The source contract: `$code->()` returns a `Mojo::Promise` that
    resolves (never rejects) to a `Ghojo::Result`. On success its
    value is `{ items => [ ... ], more => 0|1 }`; each call returns
    the next page. The Engine plan's pager is a source; tests use a
    fake.
  - Lazy (fetch only what they need; return a new `Ghojo::Collection`
    unless noted): `grep( $cb )`, `map( $cb )`, `head( $n )`,
    `first( $cb )` (returns a `Result` wrapping the item, or a
    `Failure` with `NotFound` if none), `each( $cb )` (returns
    `$self`; stops at a failure).
  - Eager (fetch up to the cap, then act): `all` returns a `Result`:
    `Success` wrapping a `Mojo::Collection`, or the `Failure` with
    the items gathered so far. `sort`, `uniq`, `reduce`, `size`,
    `flatten`, `join` are `all` followed by the `Mojo::Collection`
    method, returned inside a `Success` (or the `Failure`).
  - `truncated`: true when fetching stopped at the cap and the
    source said `more`. `failure`: the `Failure` that stopped
    fetching, or undef. Booleanizes false once a failure has
    happened, true otherwise.
  - Blocking methods call `->wait` on the source's promise. `_p`
    variants are the Engine plan's job.

- [ ] **Step 1: Write the failing test** `t/collection.t`:

```perl
use v5.40;
use Test::More 1;
use Mojo::Promise;
use Ghojo::Collection;
use Ghojo::Result::Success;
use Ghojo::Result::Failure;
use Ghojo::Error::RateLimited;

# pages: arrayref of arrayrefs; fail_at: page index that fails
sub source ( $pages, $fail_at = -1, $calls = \my $n ) {
	my $i = 0;
	sub {
		$$calls++;
		my $p = $i++;
		my $r = $p == $fail_at
			? Ghojo::Result::Failure->new( errors => [ Ghojo::Error::RateLimited->new( next_allowed => 1 ) ] )
			: Ghojo::Result::Success->new( value => { items => $pages->[$p] // [], more => $p < $#$pages ? 1 : 0 } );
		Mojo::Promise->resolve( $r );
		};
	}

subtest 'all gathers every page' => sub {
	my $c = Ghojo::Collection->new( source => source( [ [1,2], [3,4], [5] ] ) );
	my $r = $c->all;
	ok( $r );
	is_deeply( $r->value->to_array, [ 1 .. 5 ] );
	ok( ! $c->truncated );
	};

subtest 'head fetches only what it needs' => sub {
	my $calls = 0;
	my $c = Ghojo::Collection->new( source => source( [ [1,2], [3,4], [5] ], -1, \$calls ) );
	is_deeply( $c->head( 2 )->all->value->to_array, [ 1, 2 ] );
	is( $calls, 1, 'one page fetched' );
	};

subtest 'cap on a page boundary' => sub {
	my $more = Ghojo::Collection->new( source => source( [ [1,2], [3,4] ] ), cap => 2 );
	is( $more->all->value->size, 2 );
	ok( $more->truncated, 'truncated: source had more' );
	my $exact = Ghojo::Collection->new( source => source( [ [1,2] ] ), cap => 2 );
	$exact->all;
	ok( ! $exact->truncated, 'not truncated: nothing more' );
	};

subtest 'failure part way keeps gathered items' => sub {
	my $c = Ghojo::Collection->new( source => source( [ [1,2], [3,4] ], 1 ) );
	my $r = $c->all;
	ok( ! $r );
	ok( $r->has_error( 'RateLimited' ) );
	is_deeply( $r->gathered, [ 1, 2 ] );
	ok( ! $c, 'collection is false after a failure' );
	};

subtest 'lazy grep and map, eager sort' => sub {
	my $c = Ghojo::Collection->new( source => source( [ [3,1], [2] ] ) );
	my $r = $c->grep( sub { $_ > 1 } )->map( sub { $_ * 10 } )->sort( sub { $a <=> $b } );
	is_deeply( $r->value->to_array, [ 20, 30 ] );
	};

subtest 'first failure on the first page' => sub {
	my $c = Ghojo::Collection->new( source => source( [ [1] ], 0 ) );
	my $r = $c->all;
	ok( ! $r );
	is_deeply( $r->gathered, [] );
	};

done_testing();
```

- [ ] **Step 2: Run** `prove -l t/collection.t`. Expected: FAIL
  (cannot locate `Ghojo/Collection.pm`).
- [ ] **Step 3: Implement** `Ghojo::Collection`. Lazy methods build a
  new collection whose source wraps the parent's, applying the
  callback page by page; `head` stops pulling once it has `$n`.
  `Ghojo::Collection` does not inherit from `Mojo::Collection`.
  `sort` and `reduce` callbacks use `$a`/`$b` from the caller's
  package, so set those in `caller`'s package (as `Mojo::Collection`
  does), not in `Ghojo::Collection`'s.
- [ ] **Step 4: Run** `prove -l t/collection.t`. Expected: PASS.
- [ ] **Step 5: Add** `Ghojo::Collection` to `t/load.t` and
  `collection.t` to `t/test_manifest`; run `make test`. Expected: PASS.
- [ ] **Step 6: Stop and ask the owner whether to commit.**
