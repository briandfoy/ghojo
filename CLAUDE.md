# Project instructions for ghojo-v2

* Claude may commit to git when a person tells it to commit.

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
