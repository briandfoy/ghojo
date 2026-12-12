package Ghojo::Plumbing::Pulls;
use v5.40;

my %Endpoints = (
	'pulls/check-if-merged' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/merge',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 204, 404 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [], 404 => [] },
		returns     => 'boolean',
		scopes      => [],
		summary     => 'Check if a pull request has been merged',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#check-if-a-pull-request-has-been-merged',
		},
	'pulls/create' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls',
		parameters  => [
			{ name => 'owner',                 in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                  in => 'path', type => 'string',  required => true  },
			{ name => 'title',                 in => 'body', type => 'string',  required => false },
			{ name => 'head',                  in => 'body', type => 'string',  required => true  },
			{ name => 'head_repo',             in => 'body', type => 'string',  required => false },
			{ name => 'base',                  in => 'body', type => 'string',  required => true  },
			{ name => 'body',                  in => 'body', type => 'string',  required => false },
			{ name => 'maintainer_can_modify', in => 'body', type => 'boolean', required => false },
			{ name => 'draft',                 in => 'body', type => 'boolean', required => false },
			{ name => 'issue',                 in => 'body', type => 'integer', required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Create a pull request',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#create-a-pull-request',
		},
	'pulls/create-reply-for-review-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/comments/{comment_id}/replies',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			{ name => 'comment_id',  in => 'path', type => 'integer', required => true },
			{ name => 'body',        in => 'body', type => 'string',  required => true },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'Create a reply for a review comment',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#create-a-reply-for-a-review-comment',
		},
	'pulls/create-review' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true  },
			{ name => 'repo',        in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true  },
			{ name => 'commit_id',   in => 'body', type => 'string',  required => false },
			{ name => 'body',        in => 'body', type => 'string',  required => false },
			{ name => 'event',       in => 'body', type => 'string',  required => false },
			{ name => 'comments',    in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Create a review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#create-a-review-for-a-pull-request',
		},
	'pulls/create-review-comment' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/comments',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true  },
			{ name => 'repo',         in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',  in => 'path', type => 'integer', required => true  },
			{ name => 'body',         in => 'body', type => 'string',  required => true  },
			{ name => 'commit_id',    in => 'body', type => 'string',  required => true  },
			{ name => 'path',         in => 'body', type => 'string',  required => true  },
			{ name => 'position',     in => 'body', type => 'integer', required => false },
			{ name => 'side',         in => 'body', type => 'string',  required => false },
			{ name => 'line',         in => 'body', type => 'integer', required => false },
			{ name => 'start_line',   in => 'body', type => 'integer', required => false },
			{ name => 'start_side',   in => 'body', type => 'string',  required => false },
			{ name => 'in_reply_to',  in => 'body', type => 'integer', required => false },
			{ name => 'subject_type', in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'Create a review comment for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#create-a-review-comment-for-a-pull-request',
		},
	'pulls/delete-pending-review' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			{ name => 'review_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Delete a pending review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#delete-a-pending-review-for-a-pull-request',
		},
	'pulls/delete-review-comment' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}',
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
		summary     => 'Delete a review comment for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#delete-a-review-comment-for-a-pull-request',
		},
	'pulls/dismiss-review' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true  },
			{ name => 'repo',        in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true  },
			{ name => 'review_id',   in => 'path', type => 'integer', required => true  },
			{ name => 'message',     in => 'body', type => 'string',  required => true  },
			{ name => 'event',       in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Dismiss a review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#dismiss-a-review-for-a-pull-request',
		},
	'pulls/get' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => {
			200 => [ 'application/json', 'application/vnd.github.diff', 'application/vnd.github.patch' ],
			304 => [],
			},
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Get a pull request',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-a-pull-request',
		},
	'pulls/get-merge-async-result' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			{ name => 'uuid',        in => 'path', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::MergeAsyncResult',
		scopes      => [],
		summary     => 'Get the result of an asynchronous merge',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge',
		},
	'pulls/get-review' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			{ name => 'review_id',   in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Get a review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#get-a-review-for-a-pull-request',
		},
	'pulls/get-review-comment' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}',
		parameters  => [
			{ name => 'owner',      in => 'path', type => 'string',  required => true },
			{ name => 'repo',       in => 'path', type => 'string',  required => true },
			{ name => 'comment_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'Get a review comment for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#get-a-review-comment-for-a-pull-request',
		},
	'pulls/list' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls',
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'head',      in => 'query', type => 'string',  required => false },
			{ name => 'base',      in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'List pull requests',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-pull-requests',
		},
	'pulls/list-comments-for-review' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments',
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'review_id',   in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'List comments for a pull request review',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-comments-for-a-pull-request-review',
		},
	'pulls/list-commits' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/commits',
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit',
		scopes      => [],
		summary     => 'List commits on a pull request',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-commits-on-a-pull-request',
		},
	'pulls/list-files' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/files',
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::Commit::File',
		scopes      => [],
		summary     => 'List pull requests files',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-pull-requests-files',
		},
	'pulls/list-requested-reviewers' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewRequest',
		scopes      => [],
		summary     => 'Get all requested reviewers for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#get-all-requested-reviewers-for-a-pull-request',
		},
	'pulls/list-review-comments' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/comments',
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'sort',        in => 'query', type => 'string',  required => false },
			{ name => 'direction',   in => 'query', type => 'string',  required => false },
			{ name => 'since',       in => 'query', type => 'string',  required => false },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'List review comments on a pull request',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#list-review-comments-on-a-pull-request',
		},
	'pulls/list-review-comments-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/comments',
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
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
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'List review comments in a repository',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#list-review-comments-in-a-repository',
		},
	'pulls/list-reviews' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews',
		parameters  => [
			{ name => 'owner',       in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',        in => 'path',  type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'per_page',    in => 'query', type => 'integer', required => false },
			{ name => 'page',        in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'List reviews for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-reviews-for-a-pull-request',
		},
	'pulls/merge' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/merge',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'commit_title',   in => 'body', type => 'string',  required => false },
			{ name => 'commit_message', in => 'body', type => 'string',  required => false },
			{ name => 'sha',            in => 'body', type => 'string',  required => false },
			{ name => 'merge_method',   in => 'body', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::MergeResult',
		scopes      => [],
		summary     => 'Merge a pull request',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request',
		},
	'pulls/merge-async' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/merge-async',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'commit_title',   in => 'body', type => 'string',  required => false },
			{ name => 'commit_message', in => 'body', type => 'string',  required => false },
			{ name => 'sha',            in => 'body', type => 'string',  required => false },
			{ name => 'merge_method',   in => 'body', type => 'string',  required => false },
			{ name => 'merge_action',   in => 'body', type => 'string',  required => false },
			{ name => 'bypass_rules',   in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::MergeAsyncResult',
		scopes      => [],
		summary     => 'Merge a pull request asynchronously',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request-asynchronously',
		},
	'pulls/remove-requested-reviewers' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'reviewers',      in => 'body', type => 'array',   required => true  },
			{ name => 'team_reviewers', in => 'body', type => 'array',   required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Remove requested reviewers from a pull request',
		docs        => 'https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#remove-requested-reviewers-from-a-pull-request',
		},
	'pulls/request-copilot-code-review' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review',
		parameters  => [
			{ name => 'owner',         in => 'path', type => 'string',  required => true  },
			{ name => 'repo',          in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',   in => 'path', type => 'integer', required => true  },
			{ name => 'review_effort', in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest',
		scopes      => [],
		summary     => 'Request a Copilot code review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/copilot-code-review?apiVersion=2026-03-10#request-a-copilot-code-review-for-a-pull-request',
		},
	'pulls/request-reviewers' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'reviewers',      in => 'body', type => 'array',   required => false },
			{ name => 'team_reviewers', in => 'body', type => 'array',   required => false },
			],
		any_of      => [ [ 'reviewers' ], [ 'team_reviewers' ] ],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Request reviewers for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#request-reviewers-for-a-pull-request',
		},
	'pulls/rerequest-reviewers' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers/rerequest',
		parameters  => [
			{ name => 'owner',          in => 'path', type => 'string',  required => true  },
			{ name => 'repo',           in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',    in => 'path', type => 'integer', required => true  },
			{ name => 'reviewers',      in => 'body', type => 'array',   required => false },
			{ name => 'team_reviewers', in => 'body', type => 'array',   required => false },
			],
		any_of      => [ [ 'reviewers' ], [ 'team_reviewers' ] ],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Rerequest reviewers for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#rerequest-reviewers-for-a-pull-request',
		},
	'pulls/submit-review' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true  },
			{ name => 'repo',        in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true  },
			{ name => 'review_id',   in => 'path', type => 'integer', required => true  },
			{ name => 'body',        in => 'body', type => 'string',  required => false },
			{ name => 'event',       in => 'body', type => 'string',  required => true  },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Submit a review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#submit-a-review-for-a-pull-request',
		},
	'pulls/update' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}',
		parameters  => [
			{ name => 'owner',                 in => 'path', type => 'string',  required => true  },
			{ name => 'repo',                  in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',           in => 'path', type => 'integer', required => true  },
			{ name => 'title',                 in => 'body', type => 'string',  required => false },
			{ name => 'body',                  in => 'body', type => 'string',  required => false },
			{ name => 'state',                 in => 'body', type => 'string',  required => false },
			{ name => 'base',                  in => 'body', type => 'string',  required => false },
			{ name => 'maintainer_can_modify', in => 'body', type => 'boolean', required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest',
		scopes      => [],
		summary     => 'Update a pull request',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request',
		},
	'pulls/update-branch' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/update-branch',
		parameters  => [
			{ name => 'owner',             in => 'path', type => 'string',  required => true  },
			{ name => 'repo',              in => 'path', type => 'string',  required => true  },
			{ name => 'pull_number',       in => 'path', type => 'integer', required => true  },
			{ name => 'expected_head_sha', in => 'body', type => 'string',  required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::UpdateBranchResult',
		scopes      => [],
		summary     => 'Update a pull request branch',
		docs        => 'https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request-branch',
		},
	'pulls/update-review' => {
		method      => 'PUT',
		path        => '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}',
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'pull_number', in => 'path', type => 'integer', required => true },
			{ name => 'review_id',   in => 'path', type => 'integer', required => true },
			{ name => 'body',        in => 'body', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::PullRequest::Review',
		scopes      => [],
		summary     => 'Update a review for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#update-a-review-for-a-pull-request',
		},
	'pulls/update-review-comment' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/pulls/comments/{comment_id}',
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
		returns     => 'Ghojo::Type::Repository::PullRequest::ReviewComment',
		scopes      => [],
		summary     => 'Update a review comment for a pull request',
		docs        => 'https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#update-a-review-comment-for-a-pull-request',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::Pulls - the pull request operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::Pulls;

	my $endpoint = Ghojo::Plumbing::Pulls->endpoints->{'pulls/get'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/pulls/{pull_number}

=head1 DESCRIPTION

This is the table of operations in GitHub's C<pulls> category: pull
requests, their reviews, their review comments, and their review
requests. The endpoint table maps each operation's C<operationId> to
what Ghojo needs to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/pulls/{pull_number}>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>: C<path>,
C<query>, or C<body>), its C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of C<reviewers>
or C<team_reviewers>. Only an entry whose body needs at least one of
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

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation whose answer is yes or no, or C<undef> for an operation whose
response has no body.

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

=item * pulls/check-if-merged

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/merge>. Check if a pull
request has been merged. It returns true if the pull request has been
merged and false if it hasn't.
This response returns no message body.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#check-if-a-pull-request-has-been-merged>

=item * pulls/create

C<POST /repos/{owner}/{repo}/pulls>. Create a pull request. It returns
a L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#create-a-pull-request>

=item * pulls/create-reply-for-review-comment

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/comments/{comment_id}/replies>.
Create a reply for a review comment. It returns a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#create-a-reply-for-a-review-comment>

=item * pulls/create-review

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews>. Create a
review for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#create-a-review-for-a-pull-request>

=item * pulls/create-review-comment

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/comments>. Create a
review comment for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#create-a-review-comment-for-a-pull-request>

=item * pulls/delete-pending-review

C<DELETE /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}>.
Delete a pending review for a pull request. It returns the deleted
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#delete-a-pending-review-for-a-pull-request>

=item * pulls/delete-review-comment

C<DELETE /repos/{owner}/{repo}/pulls/comments/{comment_id}>. Delete a
review comment for a pull request.
This response returns no message body.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#delete-a-review-comment-for-a-pull-request>

=item * pulls/dismiss-review

C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals>.
Dismiss a review for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#dismiss-a-review-for-a-pull-request>

=item * pulls/get

C<GET /repos/{owner}/{repo}/pulls/{pull_number}>. Get a pull request.
It returns a L<Ghojo::Type::Repository::PullRequest>. GitHub can also
send the pull request as a diff or a patch, which will be a
L<Ghojo::Type::Value::Diff> or a L<Ghojo::Type::Value::Patch>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-a-pull-request>

=item * pulls/get-merge-async-result

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}>.
Get the result of an asynchronous merge. It requires the C<owner>,
C<repo>, C<pull_number>, and the C<uuid> that GitHub gave when the
merge was requested, and returns one
L<Ghojo::Type::Repository::PullRequest::MergeAsyncResult>. GitHub
keeps the result for 24 hours after its last change; after that, the
C<uuid> is not found.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge>

=item * pulls/get-review

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}>.
Get a review for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#get-a-review-for-a-pull-request>

=item * pulls/get-review-comment

C<GET /repos/{owner}/{repo}/pulls/comments/{comment_id}>. Get a review
comment for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#get-a-review-comment-for-a-pull-request>

=item * pulls/list

C<GET /repos/{owner}/{repo}/pulls>. List pull requests. It returns a
paged list of L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-pull-requests>

=item * pulls/list-comments-for-review

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments>.
List comments for a pull request review. It returns a paged list of
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-comments-for-a-pull-request-review>

=item * pulls/list-commits

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/commits>. List commits
on a pull request. It returns a paged list of
L<Ghojo::Type::Repository::Commit>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-commits-on-a-pull-request>

=item * pulls/list-files

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/files>. List pull
requests files. It returns a paged list of
L<Ghojo::Type::Repository::Commit::File>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#list-pull-requests-files>

=item * pulls/list-requested-reviewers

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers>.
Get all requested reviewers for a pull request. It requires the
C<owner>, C<repo> and C<pull_number>, and returns one
L<Ghojo::Type::Repository::PullRequest::ReviewRequest> with the users
and the teams. A reviewer who has submitted a review is no longer
requested.

L<https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#get-all-requested-reviewers-for-a-pull-request>

=item * pulls/list-review-comments

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/comments>. List review
comments on a pull request. It returns a paged list of
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#list-review-comments-on-a-pull-request>

=item * pulls/list-review-comments-for-repo

C<GET /repos/{owner}/{repo}/pulls/comments>. List review comments in a
repository. It returns a paged list of
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#list-review-comments-in-a-repository>

=item * pulls/list-reviews

C<GET /repos/{owner}/{repo}/pulls/{pull_number}/reviews>. List reviews
for a pull request. It returns a paged list of
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#list-reviews-for-a-pull-request>

=item * pulls/merge

C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge>. Merge a pull
request. It returns a
L<Ghojo::Type::Repository::PullRequest::MergeResult>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request>

=item * pulls/merge-async

C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge-async>. Merge a
pull request asynchronously, either directly or through a merge queue.
It takes these optional arguments: C<merge_action> (C<default>,
C<direct_merge> or C<merge_queue>); C<sha>, the head the pull request
must still have; C<bypass_rules>, to skip the repository rules the
token user may bypass; and, for a direct merge only, C<commit_title>,
C<commit_message> and C<merge_method> (C<merge>, C<squash> or
C<rebase>). It requires the C<owner>, C<repo> and C<pull_number>. A
success holds a
L<Ghojo::Type::Repository::PullRequest::MergeAsyncResult>. If the pull
request is already merged or already in a merge queue, GitHub answers
200 and its C<status> is C<merged> or C<enqueued>. Otherwise GitHub
answers 202, its C<status> is C<pending>, and the merge happens later;
its C<details> has the C<uuid> to give to
C<pulls/get-merge-async-result>. If a merge request is already
pending, GitHub answers 409 and makes no new request.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request-asynchronously>

=item * pulls/remove-requested-reviewers

C<DELETE /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers>.
Remove requested reviewers from a pull request. It returns the
L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#remove-requested-reviewers-from-a-pull-request>

=item * pulls/request-copilot-code-review

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review>.
Request a Copilot code review for a pull request. It requires the
C<owner>, C<repo> and C<pull_number>, and takes an optional
C<review_effort>. A success holds the new, pending request as a
L<Ghojo::Type::Repository::PullRequest::CopilotCodeReviewRequest>; the
review itself happens later. If a Copilot review is already pending,
GitHub answers 409 and makes no new request.

L<https://docs.github.com/rest/pulls/copilot-code-review?apiVersion=2026-03-10#request-a-copilot-code-review-for-a-pull-request>

=item * pulls/request-reviewers

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers>.
Request reviewers for a pull request. It returns the
L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#request-reviewers-for-a-pull-request>

=item * pulls/rerequest-reviewers

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers/rerequest>.
Rerequest reviewers for a pull request. It returns the
L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#rerequest-reviewers-for-a-pull-request>

=item * pulls/submit-review

C<POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events>.
Submit a review for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#submit-a-review-for-a-pull-request>

=item * pulls/update

C<PATCH /repos/{owner}/{repo}/pulls/{pull_number}>. Update a pull
request. It returns a L<Ghojo::Type::Repository::PullRequest>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request>

=item * pulls/update-branch

C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/update-branch>. Update
a pull request branch by merging its base branch into it, optionally
only if its head is still C<expected_head_sha>. It requires the
C<owner>, C<repo> and C<pull_number>. GitHub answers 202: the branch
is updated later. A success holds a
L<Ghojo::Type::Repository::PullRequest::UpdateBranchResult> with
GitHub's C<message> and the pull request's C<url>.

L<https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#update-a-pull-request-branch>

=item * pulls/update-review

C<PUT /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}>.
Update a review for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::Review>.

L<https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#update-a-review-for-a-pull-request>

=item * pulls/update-review-comment

C<PATCH /repos/{owner}/{repo}/pulls/comments/{comment_id}>. Update a
review comment for a pull request. It returns a
L<Ghojo::Type::Repository::PullRequest::ReviewComment>.

L<https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#update-a-review-comment-for-a-pull-request>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<pulls> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
