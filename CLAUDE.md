# Project instructions for ghojo-v2

* Claude may commit to git when a person tells it to commit.

## Start here

* A new session should look in `docs/superpowers/` first. Read the
  newest `*-handoff.md` there, then the spec in `specs/` and the plans
  in `plans/` that it points to.

## GitHub REST API schema

* The GitHub REST API's OpenAPI description is saved locally under
  `schema/`, named for the API version date it describes
  (`schema/2026-03-10.json` is `X-GitHub-Api-Version: 2026-03-10`).
  It came from `descriptions/api.github.com/` in
  `github/rest-api-description`.
* Look in `schema/` first for anything about GitHub's endpoints,
  parameters, or response schemas. Use the newest dated file. Go to
  the network only if the answer is not in that file.
* Any session may read, grep, or search the files in `schema/` at any
  time without asking first. This overrides the global rule about
  asking before running shell commands, for reading these files only.
* The file is large (about 14 MB). Search it with `grep` or read it
  in parts rather than all at once.

## Working without permission prompts

Work in whatever way is least likely to stop for a permission prompt.

* Use the Read, Edit, and Write tools for files, never the shell:
  no `cat`, `sed`, `ls`, `perl -pi`, `echo >`, or heredocs to read or
  write files.
* Run one plain shell command at a time, with absolute paths. No
  `cd`, `&&`, `||`, `;`, `$(...)`, backticks, or redirection.
* Never use zsh command expansion: no `$(...)`, backticks, `${...}`,
  globs, or brace expansion, ever.
* A pipe is fine only when every command in it is read-only, such as
  `grep ... | head`.
* Keep `grep` patterns plain. A pattern with `|`, `(`, `$`, `%`, `*`,
  or `;` can make the permission check prompt, even in quotes. Run
  several simple greps, or read the file with the Read tool instead.
* Prefer `grep`, `head`, `tail`, `wc`, `git status`, `git diff`,
  `git log`, and `podchecker`. Don't run `perl`, `prove`, `cover`,
  `curl`, or anything that installs, deletes, or moves files; the
  owner runs those.
* Temporary files go in this repo's `scratch/`, written with the
  Write tool. Don't write outside the working directory.
* Get GitHub API facts from `schema/`, not the network.
* In an unattended session, don't stop to ask. Write each open
  question, with the call you made in the meantime, to
  `scratch/questions.md`, and keep going.
