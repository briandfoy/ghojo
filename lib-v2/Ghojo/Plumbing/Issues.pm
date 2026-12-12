package Ghojo::Plumbing::Issues;
use v5.40;

my %Endpoints = (
	'issues/add-assignees' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/assignees',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'assignees',    in => 'body', type => 'array',   required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Add assignees to an issue',
		docs        => 'https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#add-assignees-to-an-issue',
		},
	'issues/add-blocked-by-dependency' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'issue_id',     in => 'body', type => 'integer', required => true },
			],
		success     => [ 201, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Add a dependency an issue is blocked by',
		docs        => 'https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#add-a-dependency-an-issue-is-blocked-by',
		},
	'issues/add-issue-field-values' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',       in => 'path', type => 'integer', required => true },
			{ name => 'issue_field_values', in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::FieldValue',
		scopes      => [],
		summary     => 'Add issue field values to an issue',
		docs        => 'https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#add-issue-field-values-to-an-issue',
		},
	'issues/add-labels' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/labels',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'labels',       in => 'body', type => 'array',   required => false },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Add labels to an issue',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#add-labels-to-an-issue',
		},
	'issues/add-relates-to' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/relates_to',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'issue_id',     in => 'body', type => 'integer', required => true },
			],
		success     => [ 201, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Add a related issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#add-a-related-issue',
		},
	'issues/add-sub-issue' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/sub_issues',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true },
			{ name => 'repo',           in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',   in => 'path', type => 'integer', required => true },
			{ name => 'sub_issue_id',   in => 'body', type => 'integer', required => true },
			{ name => 'replace_parent', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Add sub-issue',
		docs        => 'https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#add-sub-issue',
		},
	'issues/approve-suggestion' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',  in => 'path', type => 'integer', required => true },
			{ name => 'suggestion_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Suggestion',
		scopes      => [],
		summary     => 'Approve an issue suggestion',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#approve-an-issue-suggestion',
		},
	'issues/check-user-can-be-assigned' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/assignees/{assignee}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'assignee', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a user can be assigned',
		docs        => 'https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned',
		},
	'issues/check-user-can-be-assigned-to-issue' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'assignee',     in => 'path', type => 'string',  required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a user can be assigned to a issue',
		docs        => 'https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned-to-a-issue',
		},
	'issues/create' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'title',              in => 'body', type => 'string',  required => true },
			{ name => 'body',               in => 'body', type => 'string',  required => false },
			{ name => 'status',             in => 'body', type => 'string',  required => false },
			{ name => 'milestone',          in => 'body', type => 'integer', required => false },
			{ name => 'labels',             in => 'body', type => 'array',   required => false },
			{ name => 'assignees',          in => 'body', type => 'array',   required => false },
			{ name => 'issue_field_values', in => 'body', type => 'array',   required => false },
			{ name => 'type',               in => 'body', type => 'string',  required => false },
			{ name => 'parent_issue_id',    in => 'body', type => 'integer', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Create an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#create-an-issue',
		},
	'issues/create-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/comments',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'body',         in => 'body', type => 'string',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'Create an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#create-an-issue-comment',
		},
	'issues/create-issue-artifact' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/artifacts',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'type',         in => 'body', type => 'string',  required => false },
			{ name => 'name',         in => 'body', type => 'string',  required => true },
			{ name => 'body',         in => 'body', type => 'string',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Artifact',
		scopes      => [],
		summary     => 'Create an issue artifact',
		docs        => 'https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#create-an-issue-artifact',
		},
	'issues/create-label' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/labels',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'name',        in => 'body', type => 'string', required => true },
			{ name => 'color',       in => 'body', type => 'string', required => false },
			{ name => 'description', in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Create a label',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#create-a-label',
		},
	'issues/create-milestone' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/milestones',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string', required => true },
			{ name => 'repo',        in => 'path', type => 'string', required => true },
			{ name => 'title',       in => 'body', type => 'string', required => true },
			{ name => 'state',       in => 'body', type => 'string', required => false },
			{ name => 'description', in => 'body', type => 'string', required => false },
			{ name => 'due_on',      in => 'body', type => 'string', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Milestone',
		scopes      => [],
		summary     => 'Create a milestone',
		docs        => 'https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#create-a-milestone',
		},
	'issues/delete-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#delete-an-issue-comment',
		},
	'issues/delete-issue-artifact' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string',  required => true },
			{ name => 'repo',            in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',    in => 'path', type => 'integer', required => true },
			{ name => 'artifact_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an issue artifact',
		docs        => 'https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#delete-an-issue-artifact',
		},
	'issues/delete-issue-field-value' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true },
			{ name => 'repo',           in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',   in => 'path', type => 'integer', required => true },
			{ name => 'issue_field_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete an issue field value from an issue',
		docs        => 'https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#delete-an-issue-field-value-from-an-issue',
		},
	'issues/delete-label' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/labels/{name}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'name',  in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a label',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#delete-a-label',
		},
	'issues/delete-milestone' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/milestones/{milestone_number}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'milestone_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Delete a milestone',
		docs        => 'https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#delete-a-milestone',
		},
	'issues/dismiss-suggestion' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true },
			{ name => 'repo',          in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',  in => 'path', type => 'integer', required => true },
			{ name => 'suggestion_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Suggestion',
		scopes      => [],
		summary     => 'Dismiss an issue suggestion',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#dismiss-an-issue-suggestion',
		},
	'issues/get' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 301, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Get an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#get-an-issue',
		},
	'issues/get-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'Get an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#get-an-issue-comment',
		},
	'issues/get-event' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/events/{event_id}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string',  required => true },
			{ name => 'repo',     in => 'path', type => 'string',  required => true },
			{ name => 'event_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Event',
		scopes      => [],
		summary     => 'Get an issue event',
		docs        => 'https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#get-an-issue-event',
		},
	'issues/get-issue-artifact' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}',
		stub        => true,
		parameters  => [
			{ name => 'owner',           in => 'path',  type => 'string',  required => true },
			{ name => 'repo',            in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number',    in => 'path',  type => 'integer', required => true },
			{ name => 'artifact_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',        in => 'query', type => 'integer', required => false },
			{ name => 'page',            in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Artifact',
		scopes      => [],
		summary     => 'Get an issue artifact',
		docs        => 'https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#get-an-issue-artifact',
		},
	'issues/get-label' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/labels/{name}',
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			{ name => 'name',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Get a label',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#get-a-label',
		},
	'issues/get-milestone' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/milestones/{milestone_number}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'milestone_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Milestone',
		scopes      => [],
		summary     => 'Get a milestone',
		docs        => 'https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#get-a-milestone',
		},
	'issues/get-parent' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/parent',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Get parent issue',
		docs        => 'https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#get-parent-issue',
		},
	'issues/list' => {
		method      => 'GET',
		path        => '/issues',
		stub        => true,
		parameters  => [
			{ name => 'filter',    in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'labels',    in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'since',     in => 'query', type => 'string',  required => false },
			{ name => 'collab',    in => 'query', type => 'boolean', required => false },
			{ name => 'orgs',      in => 'query', type => 'boolean', required => false },
			{ name => 'owned',     in => 'query', type => 'boolean', required => false },
			{ name => 'pulls',     in => 'query', type => 'boolean', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List issues assigned to the authenticated user',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issues-assigned-to-the-authenticated-user',
		},
	'issues/list-assignees' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/assignees',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::User',
		scopes      => [],
		summary     => 'List assignees',
		docs        => 'https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#list-assignees',
		},
	'issues/list-comments' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/comments',
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'since',        in => 'query', type => 'string',  required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'List issue comments',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#list-issue-comments',
		},
	'issues/list-comments-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/comments',
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'since',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'List issue comments for a repository',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#list-issue-comments-for-a-repository',
		},
	'issues/list-dependencies-blocked-by' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List dependencies an issue is blocked by',
		docs        => 'https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#list-dependencies-an-issue-is-blocked-by',
		},
	'issues/list-dependencies-blocking' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocking',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List dependencies an issue is blocking',
		docs        => 'https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#list-dependencies-an-issue-is-blocking',
		},
	'issues/list-events' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/events',
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Event',
		scopes      => [],
		summary     => 'List issue events',
		docs        => 'https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#list-issue-events',
		},
	'issues/list-events-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/events',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Event',
		scopes      => [],
		summary     => 'List issue events for a repository',
		docs        => 'https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#list-issue-events-for-a-repository',
		},
	'issues/list-events-for-timeline' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/timeline',
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'exclude',      in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::TimelineEvent',
		scopes      => [],
		summary     => 'List timeline events for an issue',
		docs        => 'https://docs.github.com/rest/issues/timeline?apiVersion=2026-03-10#list-timeline-events-for-an-issue',
		},
	'issues/list-for-authenticated-user' => {
		method      => 'GET',
		path        => '/user/issues',
		stub        => true,
		parameters  => [
			{ name => 'filter',    in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'labels',    in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'since',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List user account issues assigned to the authenticated user',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-user-account-issues-assigned-to-the-authenticated-user',
		},
	'issues/list-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/issues',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true },
			{ name => 'filter',    in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'labels',    in => 'query', type => 'string',  required => false },
			{ name => 'type',      in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'since',     in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List organization issues assigned to the authenticated user',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-organization-issues-assigned-to-the-authenticated-user',
		},
	'issues/list-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues',
		parameters  => [
			{ name => 'owner',              in => 'path',  type => 'string',  required => true },
			{ name => 'repo',               in => 'path',  type => 'string',  required => true },
			{ name => 'milestone',          in => 'query', type => 'string',  required => false },
			{ name => 'state',              in => 'query', type => 'string',  required => false },
			{ name => 'assignee',           in => 'query', type => 'string',  required => false },
			{ name => 'type',               in => 'query', type => 'string',  required => false },
			{ name => 'creator',            in => 'query', type => 'string',  required => false },
			{ name => 'mentioned',          in => 'query', type => 'string',  required => false },
			{ name => 'issue_field_values', in => 'query', type => 'string',  required => false },
			{ name => 'labels',             in => 'query', type => 'string',  required => false },
			{ name => 'sort',               in => 'query', type => 'string',  required => false },
			{ name => 'direction',          in => 'query', type => 'string',  required => false },
			{ name => 'since',              in => 'query', type => 'string',  required => false },
			{ name => 'per_page',           in => 'query', type => 'integer', required => false },
			{ name => 'page',               in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List repository issues',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-repository-issues',
		},
	'issues/list-issue-artifacts' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/artifacts',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'type',         in => 'query', type => 'string',  required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Artifact',
		scopes      => [],
		summary     => 'List issue artifacts',
		docs        => 'https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#list-issue-artifacts',
		},
	'issues/list-issue-field-values-for-issue' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::FieldValue',
		scopes      => [],
		summary     => 'List issue field values for an issue',
		docs        => 'https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#list-issue-field-values-for-an-issue',
		},
	'issues/list-labels-for-milestone' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/milestones/{milestone_number}/labels',
		parameters  => [
			{ name => 'owner',            in => 'path',  type => 'string',  required => true },
			{ name => 'repo',             in => 'path',  type => 'string',  required => true },
			{ name => 'milestone_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',         in => 'query', type => 'integer', required => false },
			{ name => 'page',             in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'List labels for issues in a milestone',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-issues-in-a-milestone',
		},
	'issues/list-labels-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/labels',
		parameters  => [
			{ name => 'owner',    in => 'path',  type => 'string',  required => true },
			{ name => 'repo',     in => 'path',  type => 'string',  required => true },
			{ name => 'per_page', in => 'query', type => 'integer', required => false },
			{ name => 'page',     in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'List labels for a repository',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-a-repository',
		},
	'issues/list-labels-on-issue' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/labels',
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 301 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'List labels for an issue',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-an-issue',
		},
	'issues/list-milestones' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/milestones',
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Milestone',
		scopes      => [],
		summary     => 'List milestones',
		docs        => 'https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#list-milestones',
		},
	'issues/list-relates-to' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/relates_to',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List issues related to an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issues-related-to-an-issue',
		},
	'issues/list-sub-issues' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/sub_issues',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'List sub-issues',
		docs        => 'https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#list-sub-issues',
		},
	'issues/list-suggestions' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/suggestions',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true },
			{ name => 'issue_number', in => 'path',  type => 'integer', required => true },
			{ name => 'state',        in => 'query', type => 'string',  required => false },
			{ name => 'action',       in => 'query', type => 'string',  required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Suggestion',
		scopes      => [],
		summary     => 'List issue suggestions',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issue-suggestions',
		},
	'issues/lock' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/lock',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'lock_reason',  in => 'body', type => 'string',  required => false },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Lock an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#lock-an-issue',
		},
	'issues/pin-comment' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}/pin',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'Pin an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#pin-an-issue-comment',
		},
	'issues/remove-all-labels' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/labels',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 301 => [ 'application/json' ] },
		returns     => undef,
		scopes      => [],
		summary     => 'Remove all labels from an issue',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#remove-all-labels-from-an-issue',
		},
	'issues/remove-assignees' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/assignees',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'assignees',    in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Remove assignees from an issue',
		docs        => 'https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#remove-assignees-from-an-issue',
		},
	'issues/remove-dependency-blocked-by' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'issue_id',     in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Remove dependency an issue is blocked by',
		docs        => 'https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#remove-dependency-an-issue-is-blocked-by',
		},
	'issues/remove-label' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/labels/{name}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'name',         in => 'path', type => 'string',  required => true },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Remove a label from an issue',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#remove-a-label-from-an-issue',
		},
	'issues/remove-relates-to' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/relates_to/{issue_id}',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'issue_id',     in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Remove a related issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#remove-a-related-issue',
		},
	'issues/remove-sub-issue' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/sub_issue',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'sub_issue_id', in => 'body', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Remove sub-issue',
		docs        => 'https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#remove-sub-issue',
		},
	'issues/reprioritize-sub-issue' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'sub_issue_id', in => 'body', type => 'integer', required => true },
			{ name => 'after_id',     in => 'body', type => 'integer', required => false },
			{ name => 'before_id',    in => 'body', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Reprioritize sub-issue',
		docs        => 'https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#reprioritize-sub-issue',
		},
	'issues/set-issue-field-values' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',       in => 'path', type => 'integer', required => true },
			{ name => 'issue_field_values', in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::FieldValue',
		scopes      => [],
		summary     => 'Set issue field values for an issue',
		docs        => 'https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#set-issue-field-values-for-an-issue',
		},
	'issues/set-labels' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/labels',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			{ name => 'labels',       in => 'body', type => 'array',   required => false },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Set labels for an issue',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#set-labels-for-an-issue',
		},
	'issues/unlock' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/lock',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'issue_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unlock an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#unlock-an-issue',
		},
	'issues/unpin-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}/pin',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [],
		summary     => 'Unpin an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#unpin-an-issue-comment',
		},
	'issues/update' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}',
		parameters  => [
			{ name => 'owner',              in => 'path', type => 'string',  required => true },
			{ name => 'repo',               in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',       in => 'path', type => 'integer', required => true },
			{ name => 'title',              in => 'body', type => 'string',  required => false },
			{ name => 'body',               in => 'body', type => 'string',  required => false },
			{ name => 'state',              in => 'body', type => 'string',  required => false },
			{ name => 'status',             in => 'body', type => 'string',  required => false },
			{ name => 'state_reason',       in => 'body', type => 'string',  required => false },
			{ name => 'duplicate_issue_id', in => 'body', type => 'integer', required => false },
			{ name => 'milestone',          in => 'body', type => 'integer', required => false },
			{ name => 'labels',             in => 'body', type => 'array',   required => false },
			{ name => 'assignees',          in => 'body', type => 'array',   required => false },
			{ name => 'issue_field_values', in => 'body', type => 'array',   required => false },
			{ name => 'type',               in => 'body', type => 'string',  required => false },
			],
		success     => [ 200, 301 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 301 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue',
		scopes      => [],
		summary     => 'Update an issue',
		docs        => 'https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#update-an-issue',
		},
	'issues/update-comment' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/issues/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			{ name => 'body',       in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Comment',
		scopes      => [],
		summary     => 'Update an issue comment',
		docs        => 'https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#update-an-issue-comment',
		},
	'issues/update-issue-artifact' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string',  required => true },
			{ name => 'repo',            in => 'path', type => 'string',  required => true },
			{ name => 'issue_number',    in => 'path', type => 'integer', required => true },
			{ name => 'artifact_number', in => 'path', type => 'integer', required => true },
			{ name => 'name',            in => 'body', type => 'string',  required => false },
			{ name => 'body',            in => 'body', type => 'string',  required => false },
			],
		any_of      => [ [ 'name' ], [ 'body' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Issue::Artifact',
		scopes      => [],
		summary     => 'Update an issue artifact',
		docs        => 'https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#update-an-issue-artifact',
		},
	'issues/update-label' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/labels/{name}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'name',        in => 'path', type => 'string',  required => true },
			{ name => 'new_name',    in => 'body', type => 'string',  required => false },
			{ name => 'color',       in => 'body', type => 'string',  required => false },
			{ name => 'description', in => 'body', type => 'string',  required => false },
			{ name => 'archived',    in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Label',
		scopes      => [],
		summary     => 'Update a label',
		docs        => 'https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#update-a-label',
		},
	'issues/update-milestone' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/milestones/{milestone_number}',
		parameters  => [
			{ name => 'owner',            in => 'path', type => 'string',  required => true },
			{ name => 'repo',             in => 'path', type => 'string',  required => true },
			{ name => 'milestone_number', in => 'path', type => 'integer', required => true },
			{ name => 'title',            in => 'body', type => 'string',  required => false },
			{ name => 'state',            in => 'body', type => 'string',  required => false },
			{ name => 'description',      in => 'body', type => 'string',  required => false },
			{ name => 'due_on',           in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Milestone',
		scopes      => [],
		summary     => 'Update a milestone',
		docs        => 'https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#update-a-milestone',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Issues - the issue, label, milestone, and comment operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Issues;

	my $endpoint = Ghojo::Plumbing::Issues->endpoints->{'issues/get-label'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/labels/{name}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<issues> category, which
covers issues, their comments, events, and timelines, a repository's
labels and milestones, and who can be assigned. The endpoint table
maps each operation's C<operationId> to what Ghojo needs to make the
request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/labels/{name}>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>: C<path>,
C<query>, or C<body>), its C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of an artifact's
new C<name> or C<body>. Only an entry whose body needs at least one of
several sets has this key.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a paged list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, or of each item in a
list. C<undef> if a successful response has no body, and C<boolean> if
the answer is the status itself, yes or no.

=item * scopes

An array reference of the classic token scopes that every call of the
operation needs. The call needs all of them, not just one.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * issues/add-assignees

C<POST /repos/{owner}/{repo}/issues/{issue_number}/assignees>. Add
assignees to an issue. It returns the issue as a
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#add-assignees-to-an-issue>

=item * issues/add-blocked-by-dependency

C<POST /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by>.
Add a dependency an issue is blocked by. It requires C<owner>,
C<repo>, C<issue_number>, and the C<issue_id> of the blocking issue,
and returns the blocked issue as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#add-a-dependency-an-issue-is-blocked-by>

=item * issues/add-issue-field-values

C<POST /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values>.
Add issue field values to an issue. It requires C<owner>, C<repo>, and
C<issue_number>, and can take C<issue_field_values>; an empty list
clears the issue's field values. It returns every field value now on
the issue, each a L<Ghojo::Type::Repository::Issue::FieldValue>.

L<https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#add-issue-field-values-to-an-issue>

=item * issues/add-labels

C<POST /repos/{owner}/{repo}/issues/{issue_number}/labels>. Add labels
to an issue. It returns every label now on the issue, each a
L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#add-labels-to-an-issue>

=item * issues/add-relates-to

C<POST /repos/{owner}/{repo}/issues/{issue_number}/relates_to>. Add a
related issue. It requires C<owner>, C<repo>, C<issue_number>, and the
C<issue_id> of the related issue, and returns the issue as a
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#add-a-related-issue>

=item * issues/add-sub-issue

C<POST /repos/{owner}/{repo}/issues/{issue_number}/sub_issues>. Add
sub-issue. It requires C<owner>, C<repo>, C<issue_number>, and the
C<sub_issue_id> to add, and can take C<replace_parent>. It returns the
parent issue as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#add-sub-issue>

=item * issues/approve-suggestion

C<POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve>.
Approve an issue suggestion, which makes the change it suggests. It
requires C<owner>, C<repo>, C<issue_number>, and C<suggestion_id>, and
returns the suggestion as a
L<Ghojo::Type::Repository::Issue::Suggestion>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#approve-an-issue-suggestion>

=item * issues/check-user-can-be-assigned

C<GET /repos/{owner}/{repo}/assignees/{assignee}>. Check if a user can
be assigned. It returns true if the user can be assigned to the
repository's issues and false if not.

L<https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned>

=item * issues/check-user-can-be-assigned-to-issue

C<GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}>.
Check if a user can be assigned to a issue. It returns true if the
user can be assigned to the issue and false if not.

L<https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned-to-a-issue>

=item * issues/create

C<POST /repos/{owner}/{repo}/issues>. Create an issue. It returns the
new issue as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#create-an-issue>

=item * issues/create-comment

C<POST /repos/{owner}/{repo}/issues/{issue_number}/comments>. Create an
issue comment. It returns the new comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#create-an-issue-comment>

=item * issues/create-issue-artifact

C<POST /repos/{owner}/{repo}/issues/{issue_number}/artifacts>. Create
an issue artifact. It requires C<owner>, C<repo>, C<issue_number>,
C<name>, and C<body>, and can take C<type>. It returns the new artifact
as a L<Ghojo::Type::Repository::Issue::Artifact>.

L<https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#create-an-issue-artifact>

=item * issues/create-label

C<POST /repos/{owner}/{repo}/labels>. Create a label. It returns the
new label as a L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#create-a-label>

=item * issues/create-milestone

C<POST /repos/{owner}/{repo}/milestones>. Create a milestone. It
returns the new milestone as a L<Ghojo::Type::Repository::Milestone>.

L<https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#create-a-milestone>

=item * issues/delete-comment

C<DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}>. Delete an
issue comment. This response returns no message body.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#delete-an-issue-comment>

=item * issues/delete-issue-artifact

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}>.
Delete an issue artifact. It requires C<owner>, C<repo>,
C<issue_number>, and C<artifact_number>. This response returns no
message body.

L<https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#delete-an-issue-artifact>

=item * issues/delete-issue-field-value

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}>.
Delete an issue field value from an issue. It requires C<owner>,
C<repo>, C<issue_number>, and C<issue_field_id>. This response returns
no message body.

L<https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#delete-an-issue-field-value-from-an-issue>

=item * issues/delete-label

C<DELETE /repos/{owner}/{repo}/labels/{name}>. Delete a label. This
response returns no message body.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#delete-a-label>

=item * issues/delete-milestone

C<DELETE /repos/{owner}/{repo}/milestones/{milestone_number}>. Delete a
milestone. This response returns no message body.

L<https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#delete-a-milestone>

=item * issues/dismiss-suggestion

C<POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss>.
Dismiss an issue suggestion without making the change it suggests. It
requires C<owner>, C<repo>, C<issue_number>, and C<suggestion_id>, and
returns the suggestion as a
L<Ghojo::Type::Repository::Issue::Suggestion>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#dismiss-an-issue-suggestion>

=item * issues/get

C<GET /repos/{owner}/{repo}/issues/{issue_number}>. Get an issue. It
returns a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#get-an-issue>

=item * issues/get-comment

C<GET /repos/{owner}/{repo}/issues/comments/{comment_id}>. Get an issue
comment. It returns a L<Ghojo::Type::Repository::Issue::Comment>.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#get-an-issue-comment>

=item * issues/get-event

C<GET /repos/{owner}/{repo}/issues/events/{event_id}>. Get an issue
event. It returns a L<Ghojo::Type::Repository::Issue::Event>.

L<https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#get-an-issue-event>

=item * issues/get-issue-artifact

C<GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}>.
Get an issue artifact. It returns a
L<Ghojo::Type::Repository::Issue::Artifact>, and can also return the
artifact's version history, in pages. Not implemented yet.

L<https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#get-an-issue-artifact>

=item * issues/get-label

C<GET /repos/{owner}/{repo}/labels/{name}>. Get a label. It returns a
L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#get-a-label>

=item * issues/get-milestone

C<GET /repos/{owner}/{repo}/milestones/{milestone_number}>. Get a
milestone. It returns a L<Ghojo::Type::Repository::Milestone>.

L<https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#get-a-milestone>

=item * issues/get-parent

C<GET /repos/{owner}/{repo}/issues/{issue_number}/parent>. Get parent
issue. It requires C<owner>, C<repo>, and the C<issue_number> of a
sub-issue, and returns its parent as one
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#get-parent-issue>

=item * issues/list

C<GET /issues>. List issues assigned to the authenticated user. It
returns the issues and pull requests assigned to the token user in
every repository the token user can see, each a
L<Ghojo::Type::Repository::Issue>, in pages. Not implemented yet.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issues-assigned-to-the-authenticated-user>

=item * issues/list-assignees

C<GET /repos/{owner}/{repo}/assignees>. List assignees. It returns the
people who can be assigned to the repository's issues, each a
L<Ghojo::Type::User>, in pages.

L<https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#list-assignees>

=item * issues/list-comments

C<GET /repos/{owner}/{repo}/issues/{issue_number}/comments>. List issue
comments. It returns the issue's comments, each a
L<Ghojo::Type::Repository::Issue::Comment>, in pages.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#list-issue-comments>

=item * issues/list-comments-for-repo

C<GET /repos/{owner}/{repo}/issues/comments>. List issue comments for a
repository. It returns the comments on all of the repository's issues,
each a L<Ghojo::Type::Repository::Issue::Comment>, in pages.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#list-issue-comments-for-a-repository>

=item * issues/list-dependencies-blocked-by

C<GET /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by>.
List dependencies an issue is blocked by. It returns the issues that
block it, each a L<Ghojo::Type::Repository::Issue>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#list-dependencies-an-issue-is-blocked-by>

=item * issues/list-dependencies-blocking

C<GET /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocking>.
List dependencies an issue is blocking. It returns the issues it
blocks, each a L<Ghojo::Type::Repository::Issue>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#list-dependencies-an-issue-is-blocking>

=item * issues/list-events

C<GET /repos/{owner}/{repo}/issues/{issue_number}/events>. List issue
events. It returns the issue's events, each a
L<Ghojo::Type::Repository::Issue::Event>, in pages.

L<https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#list-issue-events>

=item * issues/list-events-for-repo

C<GET /repos/{owner}/{repo}/issues/events>. List issue events for a
repository. It returns the events on all of the repository's issues,
each a L<Ghojo::Type::Repository::Issue::Event>, in pages.

L<https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#list-issue-events-for-a-repository>

=item * issues/list-events-for-timeline

C<GET /repos/{owner}/{repo}/issues/{issue_number}/timeline>. List
timeline events for an issue. It returns the issue's timeline, each
entry a L<Ghojo::Type::Repository::Issue::TimelineEvent>, in pages.

L<https://docs.github.com/rest/issues/timeline?apiVersion=2026-03-10#list-timeline-events-for-an-issue>

=item * issues/list-for-authenticated-user

C<GET /user/issues>. List user account issues assigned to the
authenticated user. It returns the issues and pull requests assigned
to the token user in the repositories the token user owns or is a
member of, each a L<Ghojo::Type::Repository::Issue>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-user-account-issues-assigned-to-the-authenticated-user>

=item * issues/list-for-org

C<GET /orgs/{org}/issues>. List organization issues assigned to the
authenticated user. It returns the organization's issues and pull
requests assigned to the token user, each a
L<Ghojo::Type::Repository::Issue>, in pages. Not implemented yet.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-organization-issues-assigned-to-the-authenticated-user>

=item * issues/list-for-repo

C<GET /repos/{owner}/{repo}/issues>. List repository issues. It
returns the repository's issues and pull requests, each a
L<Ghojo::Type::Repository::Issue>, in pages.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-repository-issues>

=item * issues/list-issue-artifacts

C<GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts>. List
issue artifacts. It returns the issue's artifacts, each a
L<Ghojo::Type::Repository::Issue::Artifact>, in pages. Not implemented
yet.

L<https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#list-issue-artifacts>

=item * issues/list-issue-field-values-for-issue

C<GET /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values>.
List issue field values for an issue. It returns the issue's field
values, each a L<Ghojo::Type::Repository::Issue::FieldValue>, in
pages. Not implemented yet.

L<https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#list-issue-field-values-for-an-issue>

=item * issues/list-labels-for-milestone

C<GET /repos/{owner}/{repo}/milestones/{milestone_number}/labels>. List
labels for issues in a milestone. It returns the labels, each a
L<Ghojo::Type::Repository::Label>, in pages.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-issues-in-a-milestone>

=item * issues/list-labels-for-repo

C<GET /repos/{owner}/{repo}/labels>. List labels for a repository. It
returns the repository's labels, each a
L<Ghojo::Type::Repository::Label>, in pages.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-a-repository>

=item * issues/list-labels-on-issue

C<GET /repos/{owner}/{repo}/issues/{issue_number}/labels>. List labels
for an issue. It returns the issue's labels, each a
L<Ghojo::Type::Repository::Label>, in pages.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-an-issue>

=item * issues/list-milestones

C<GET /repos/{owner}/{repo}/milestones>. List milestones. It returns
the repository's milestones, each a
L<Ghojo::Type::Repository::Milestone>, in pages.

L<https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#list-milestones>

=item * issues/list-relates-to

C<GET /repos/{owner}/{repo}/issues/{issue_number}/relates_to>. List
issues related to an issue. It returns the related issues, each a
L<Ghojo::Type::Repository::Issue>, in pages. Not implemented yet.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issues-related-to-an-issue>

=item * issues/list-sub-issues

C<GET /repos/{owner}/{repo}/issues/{issue_number}/sub_issues>. List
sub-issues. It returns the issue's sub-issues, each a
L<Ghojo::Type::Repository::Issue>, in pages. Not implemented yet.

L<https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#list-sub-issues>

=item * issues/list-suggestions

C<GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions>. List
issue suggestions. It returns the issue's suggestions, each a
L<Ghojo::Type::Repository::Issue::Suggestion>, in pages. Not
implemented yet.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issue-suggestions>

=item * issues/lock

C<PUT /repos/{owner}/{repo}/issues/{issue_number}/lock>. Lock an issue.
This response returns no message body.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#lock-an-issue>

=item * issues/pin-comment

C<PUT /repos/{owner}/{repo}/issues/comments/{comment_id}/pin>. Pin an
issue comment. It returns the pinned comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#pin-an-issue-comment>

=item * issues/remove-all-labels

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels>. Remove
all labels from an issue. This response returns no message body.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#remove-all-labels-from-an-issue>

=item * issues/remove-assignees

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/assignees>. Remove
assignees from an issue. It returns the issue as a
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#remove-assignees-from-an-issue>

=item * issues/remove-dependency-blocked-by

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}>.
Remove dependency an issue is blocked by. It requires C<owner>,
C<repo>, C<issue_number>, and the C<issue_id> of the blocking issue,
and returns the issue that was blocked as a
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#remove-dependency-an-issue-is-blocked-by>

=item * issues/remove-label

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/labels/{name}>.
Remove a label from an issue. It returns the labels left on the issue,
each a L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#remove-a-label-from-an-issue>

=item * issues/remove-relates-to

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/relates_to/{issue_id}>.
Remove a related issue. It requires C<owner>, C<repo>,
C<issue_number>, and the C<issue_id> of the related issue, and returns
the issue as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#remove-a-related-issue>

=item * issues/remove-sub-issue

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/sub_issue>. Remove
sub-issue. It requires C<owner>, C<repo>, C<issue_number>, and the
C<sub_issue_id> to remove, and returns the parent issue as a
L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#remove-sub-issue>

=item * issues/reprioritize-sub-issue

C<PATCH /repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority>.
Move a sub-issue to a different place in its parent's list. It
requires C<owner>, C<repo>, C<issue_number>, and the C<sub_issue_id>
to move, and takes either C<after_id> or C<before_id>, the id of the
sub-issue to put it after or before. A success holds the parent issue
as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/sub-issues?apiVersion=2026-03-10#reprioritize-sub-issue>

=item * issues/set-issue-field-values

C<PUT /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values>.
Set issue field values for an issue, replacing the ones it had. It
requires C<owner>, C<repo>, and C<issue_number>, and can take
C<issue_field_values>, a list of up to 25 hashes, each with a
C<field_id> and a C<value>. It returns every field value now on the
issue, each a L<Ghojo::Type::Repository::Issue::FieldValue>.

L<https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#set-issue-field-values-for-an-issue>

=item * issues/set-labels

C<PUT /repos/{owner}/{repo}/issues/{issue_number}/labels>. Set labels
for an issue, replacing the ones it had. It returns the issue's labels,
each a L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#set-labels-for-an-issue>

=item * issues/unlock

C<DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock>. Unlock an
issue. This response returns no message body.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#unlock-an-issue>

=item * issues/unpin-comment

C<DELETE /repos/{owner}/{repo}/issues/comments/{comment_id}/pin>. Unpin
an issue comment. This response returns no message body.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#unpin-an-issue-comment>

=item * issues/update

C<PATCH /repos/{owner}/{repo}/issues/{issue_number}>. Update an issue.
It returns the updated issue as a L<Ghojo::Type::Repository::Issue>.

L<https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#update-an-issue>

=item * issues/update-comment

C<PATCH /repos/{owner}/{repo}/issues/comments/{comment_id}>. Update an
issue comment. It returns the updated comment as a
L<Ghojo::Type::Repository::Issue::Comment>.

L<https://docs.github.com/rest/issues/comments?apiVersion=2026-03-10#update-an-issue-comment>

=item * issues/update-issue-artifact

C<PATCH /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}>.
Update an issue artifact. It requires C<owner>, C<repo>,
C<issue_number> and C<artifact_number>, and at least one of a new
C<name> and a new C<body>. A success holds the updated artifact as a
L<Ghojo::Type::Repository::Issue::Artifact>.

L<https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#update-an-issue-artifact>

=item * issues/update-label

C<PATCH /repos/{owner}/{repo}/labels/{name}>. Update a label. It
returns the updated label as a L<Ghojo::Type::Repository::Label>.

L<https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#update-a-label>

=item * issues/update-milestone

C<PATCH /repos/{owner}/{repo}/milestones/{milestone_number}>. Update a
milestone. It returns the updated milestone as a
L<Ghojo::Type::Repository::Milestone>.

L<https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#update-a-milestone>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for issues

L<https://docs.github.com/en/rest/issues?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<issues> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

=back

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <bdfoy@cpan.org> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2026, brian d foy <bdfoy@cpan.org>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A LICENSE file should have accompanied
this distribution.

=cut

__PACKAGE__
