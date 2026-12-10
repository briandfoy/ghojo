# Plan: fill in the stub entries (2026-12-09)

Fill in every stub in the `Ghojo::Plumbing::*` tables with everything
the schema says about its endpoint, **without implementing it**. A
filled stub keeps `stub => true`, so the engine still answers it with
`Ghojo::Error::NoMethod` and sends nothing (the engine checks `stub`
before anything else; no engine change is needed).

The work runs unattended: a new session reads this plan, starts
subagents, and finishes without stopping for permission prompts or
questions.

## Kickoff prompt for the new session

Paste this into a new session started in `/Users/brian/Dev/ghojo-v2`
on branch `v2`, in **Accept edits** (or Auto) permission mode:

> Read `docs/superpowers/plans/2026-12-09-fill-stub-entries.md` and
> carry it out, start to finish, using subagents as it says. Work
> unattended: don't stop to ask; write open questions to the files the
> plan names and keep going. Don't run perl, prove or any tests.
> When it's done, commit the result on `v2` (don't push) and write the
> handoff the plan describes.

Delete the "commit" sentence to review before committing.

## Rules every agent follows

Put these, word for word, in every subagent's prompt.

* Use the Read, Edit and Write tools for files. Never use the shell
  to read or write a file: no `cat`, `sed`, `echo >`, heredocs,
  `perl -pi`.
* Run one plain shell command at a time with absolute paths: no `cd`,
  `&&`, `||`, `;`, `$(...)`, backticks or redirection. A pipe only
  between read-only commands, such as `grep ... | head`.
* Keep `grep` patterns plain: no `|`, `(`, `$`, `%`, `*` or `;`, even
  in quotes. Run several simple greps instead of one clever one, or
  Read the file at a line offset.
* Never run `perl`, `prove`, `cover`, `curl`, or anything that
  installs, deletes or moves files. `podchecker` is allowed.
* Get every GitHub fact from `/Users/brian/Dev/ghojo-v2/schema/2026-03-10.json`
  (14 MB). Never read it whole: grep for the line, then Read about
  150 lines from there.
* Edit only the files your brief names. Another agent may be editing
  other files at the same time.
* Don't stop to ask. Make the call, and write the question and the
  call you made to your own notes file (named in your brief).
* Don't commit.

## What a filled stub looks like

A filled stub has every key a full entry has, plus `stub => true`
right after `path`, aligned like a full entry:

```perl
	'actions/list-repo-variables' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/actions/variables',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true  },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => 'variables',
		media_types => [ 'application/json' ],
		returns     => 'Ghojo::Type::Variable',
		scopes      => [ 'repo' ],
		summary     => 'List repository variables',
		docs        => 'https://docs.github.com/rest/actions/variables?apiVersion=2026-03-10#list-repository-variables',
		},
```

The existing full entries in each table are the model; match them.
Where to find each value in the schema:

* `parameters`: the operation's `parameters` (path and query), in
  schema order, then the JSON `requestBody` properties as
  `in => 'body'`. Resolve each `#/components/parameters/...`
  reference. `required` comes from the schema; `type` is the schema
  type (`string`, `integer`, `boolean`, `array`, `object`).
* `success`: every 2xx status in `responses`, plus `304` where
  listed. Add `404` only for a yes-or-no operation.
* `pages`: true when the operation takes `per_page` or `page`, or its
  docs say the results come in pages.
* `list_key`: for a paged list that the schema wraps in an object
  (such as `total_count` plus an array), the key of the array.
  Otherwise `undef`.
* `media_types`: the content types of the success response; `[]` when
  the success has no body.
* `returns`: the type class for the success response's schema (see
  below), `undef` for no body, or `'boolean'` for a yes-or-no
  operation (204 for yes, 404 for no).
* `scopes`: the classic token scopes the operation's description
  names, such as "personal access tokens (classic) need the `repo`
  scope". `[]` when it names none.

### Finding the type for `returns`

Each type module lists the schemas it covers, under "It comes from
these API schemas:", as `=item * C<schema-name>`. To find the type for
a response schema, grep `lib-v2/Ghojo/Type` for `C<schema-name>`. For a
list, use the type of the array's items.

If no type lists the schema, use the class name the design spec's
naming rules would give it (`docs/superpowers/specs/2026-12-02-ghojo-v2-design.md`,
"Types"), and add a line to your notes file under "Missing types":
the operationId, the schema name, and the class you used. Don't create
type modules.

### Searching the schema without prompts

Keep every pattern a bare, unquoted word: no quotes, backslashes, `{`,
`:` or spaces in it. Those make the permission check prompt.

* Find an operation: `grep -n actions/list-repo-variables /Users/brian/Dev/ghojo-v2/schema/2026-03-10.json`,
  pick the `operationId` hit, then Read from a few lines above that.
* Find a shared parameter, such as `per-page`: `grep -n per-page ...`
  and Read the hit that falls inside `components/parameters`. Find
  where that section starts once with `grep -n parameters ... | tail`
  near the end of the file.
* Find a schema, such as `actions-variable`:
  `grep -n actions-variable ...` and use the hit inside
  `components/schemas`.

## Work for each module agent

A module agent gets one section and fills every stub in it. For each
stub it:

1. Fills in the entry in `lib-v2/Ghojo/Plumbing/<Section>.pm` as shown
   above, keeping `stub => true`.
2. Rewrites that operation's POD item in the same module, like the
   POD of the implemented operations, saying what it takes and what
   it returns, and ends it with "Not implemented yet." Keep the docs
   link.
3. In `lib-v2/Ghojo/Porcelain/<Section>.pm`, under `=head2 Stubs`,
   gives the stub's `=item` the same argument signature style the
   Methods list uses, such as
   `=item * actions_list_repo_variables( owner => OWNER, repo => REPO [, per_page => N, page => N ] )`.
   It keeps the one-line description and stays in the Stubs list.

POD rules: say what the method does for the caller, never how the
code works; say "the token user" for the authenticated user; wrap
prose near 72 columns.

At the end it runs `podchecker` on both files and reports: how many
stubs it filled, any it couldn't fill and why, and the names of its
notes file entries.

## The modules

The work is split by module: one subagent per section, and only that
subagent edits that section's files
(`lib-v2/Ghojo/Plumbing/<Section>.pm` and
`lib-v2/Ghojo/Porcelain/<Section>.pm`). All nine run in parallel.

| Section    | Stubs |
| ---------- | ----- |
| Actions    | 189   |
| Codespaces | 27    |
| Dependabot | 14    |
| Issues     | 27    |
| Meta       | 2     |
| Orgs       | 78    |
| Pulls      | 5     |
| Repos      | 173   |
| Users      | 26    |

Gists, Licenses and RateLimit have no stubs.

Each module agent writes its notes to its own file,
`scratch/stub-fill/<Section>.md`, so no two agents write the same
file.

Actions and Repos are long. Their agents should work through the stubs
in table order, saving each entry as they go, so the work survives if
the agent's context is compacted. Before starting, an agent checks
which stubs in its module already have a `parameters` key and skips
them, so a restarted agent picks up where the last one stopped.

## Orchestration

The new session is the orchestrator. It doesn't fill stubs itself.

1. Read this plan, the newest handoff in `docs/superpowers/`, and one
   full entry and one stub in `lib-v2/Ghojo/Plumbing/Actions.pm`.
2. Start nine background subagents, one per module in "The modules"
   (Agent tool, `run_in_background: true`, general-purpose). Give
   each the rules above, the "What a filled stub looks like" and
   "Work for each module agent" sections, its two file names, and its
   notes file.
3. When a module agent finishes, check its report. If it left stubs
   unfilled, start one new agent for that same module to finish them
   (it skips the filled ones). After that, leave any that remain and
   log them in `scratch/questions.md`. Never start a second agent on a
   module while one is still working on it.
4. When all nine modules are done, start the **finishing agent**
   (below). When it's done, start the **checking agent** (below).
5. Fix what the checking agent reports, with at most one agent per
   module at a time if there's a lot, then run `podchecker` on every
   `lib-v2/Ghojo/Plumbing/*.pm`, `lib-v2/Ghojo/Porcelain/*.pm` and
   changed `t-v2/plumbing/*.t`.
6. Merge the nine notes files into `scratch/questions.md` (open
   questions and missing types, each with the call that was made).
7. Write the handoff `docs/superpowers/2026-12-10-ghojo-v2-handoff.md`
   (or the next day's date): what was filled, counts per module,
   missing types, open questions, and that no test was run.
8. Commit on `v2` if the kickoff prompt said to. Never push.

### Finishing agent

One agent, after all the module agents are done, because these edits
touch every module's files:

* In each of the 12 `lib-v2/Ghojo/Plumbing/*.pm`, change the `stub`
  item under DESCRIPTION. It now says a stub has every key a full
  entry has, and calling it returns a failure without sending
  anything.
* In each `t-v2/plumbing/*.t` that has a `stubs` subtest (actions,
  codespaces, dependabot, issues, meta, orgs, pulls, repos, users):
  * replace the `has the stub keys` check with
    `is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";`
  * add the path-placeholder check the `implemented` subtest already
    has, so each stub lists its path placeholders as required path
    parameters, in order;
  * update the POD above the subtest to say so;
  * follow the project's test style: Test::More calls without
    parentheses, postfix dereference, no `__DATA__`.
* Leave the stub counts alone: filling a stub doesn't change them.

### Checking agent

Read-only. For every module, it checks that:

* every stub has exactly the full entry's keys plus `stub`, with
  `stub` true;
* each stub's path placeholders are its required path parameters, in
  order;
* every `returns` class exists under `lib-v2/Ghojo/Type`, or is in a
  module's "Missing types" list;
* no implemented entry changed (compare with `git diff`);
* every stub's Porcelain item has an argument signature, and the
  Methods and Stubs lists still match the table;
* the POD wording follows the rules above.

It reports each problem with the file and line.

## Done when

* Every stub in the nine modules is filled and still a stub.
* The Plumbing POD, Porcelain POD and the nine tests describe the
  filled stubs.
* `podchecker` passes on every changed file.
* `scratch/questions.md` holds the open questions and missing types,
  and the handoff is written.
* No test has been run; the owner runs them.
