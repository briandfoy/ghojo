package Ghojo::Type::Repository;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		allow_auto_merge
		allow_forking
		allow_merge_commit
		allow_rebase_merge
		allow_squash_merge
		allow_update_branch
		anonymous_access_enabled
		archive_url
		archived
		assignees_url
		blobs_url
		branches_url
		clone_url
		code_of_conduct
		code_search_index_status
		collaborators_url
		comments_url
		commits_url
		compare_url
		contents_url
		contributors_url
		created_at
		custom_properties
		default_branch
		delete_branch_on_merge
		deployments_url
		description
		disabled
		downloads_url
		events_url
		fork
		forks
		forks_count
		forks_url
		full_name
		git_commits_url
		git_refs_url
		git_tags_url
		git_url
		has_discussions
		has_downloads
		has_issues
		has_pages
		has_projects
		has_pull_requests
		has_wiki
		homepage
		hooks_url
		html_url
		id
		is_template
		issue_comment_url
		issue_events_url
		issues_url
		keys_url
		labels_url
		language
		languages_url
		license
		master_branch
		merge_commit_message
		merge_commit_title
		merges_url
		milestones_url
		mirror_url
		name
		network_count
		node_id
		notifications_url
		open_issues
		open_issues_count
		organization
		owner
		parent
		permissions
		private
		pull_request_creation_policy
		pulls_url
		pushed_at
		releases_url
		repo
		role_name
		security_and_analysis
		size
		source
		squash_merge_commit_message
		squash_merge_commit_title
		ssh_url
		stargazers_count
		stargazers_url
		starred_at
		statuses_url
		subscribers_count
		subscribers_url
		subscription_url
		svn_url
		tags_url
		teams_url
		temp_clone_token
		template_repository
		topics
		trees_url
		updated_at
		url
		use_squash_pr_title_as_default
		visibility
		watchers
		watchers_count
		web_commit_signoff_required
		);
	}

sub _user_fields ( $class ) { qw(organization owner) }

sub _repository_fields ( $class ) { qw(parent repo source template_repository) }

sub _datetime_fields ( $class ) { qw(created_at pushed_at starred_at updated_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository - a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository;

	my $repository = Ghojo::Type::Repository->new( {
		name       => 'Hello-World',
		full_name  => 'octocat/Hello-World',
		owner      => { login => 'octocat', id => 1 },
		private    => false,
		created_at => '2011-01-26T19:01:12Z',
		} );

	say $repository->full_name;                   # octocat/Hello-World
	say $repository->owner->login;                # octocat
	say $repository->created_at->as_utc_string;   # 2011-01-26T19:01:12Z

=head1 DESCRIPTION

This represents a repository on GitHub, owned by a user or an
organization.

GitHub sends a repository in several sizes. Most responses that mention
a repository, such as the repository of an event or a check suite, send
the short record: the name, the owner, whether it is private or a fork,
and URLs. The endpoints that list repositories, such as
C</users/{username}/repos> and C</orgs/{org}/repos>, send a longer
record that adds counts, dates, the default branch, and the topics. The
C</repos/{owner}/{repo}> endpoints that get, create, and update one
repository send the full record, which adds the merge settings, the
C<parent> and C<source> of a fork, and the C<template_repository> it was
made from. A team's repository adds the team's C<permissions> and
C<role_name>. When you ask for star times, a starred repository is a
C<repo> with the time it was starred, C<starred_at>.

It comes from these API schemas:

=over 4

=item * C<repository>

=item * C<nullable-repository>

=item * C<minimal-repository>

=item * C<nullable-minimal-repository>

=item * C<simple-repository>

=item * C<full-repository>

=item * C<team-repository>

=item * C<starred-repository>

=back

=over 4

=item * new( HASH_REF )

Create a new repository from HASH_REF, a repository as GitHub sends it.
It warns about each key that is not a repository field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>. Most fields are not in the short record;
the ones that are say so.

=over 4

=item * allow_auto_merge

A boolean. Whether pull requests can use auto-merge. Only in the full
record.

=item * allow_forking

A boolean. Whether people can fork the repository.

=item * allow_merge_commit

A boolean. Whether pull requests can be merged with a merge commit.
Only in the full record.

=item * allow_rebase_merge

A boolean. Whether pull requests can be rebased and merged. Only in the
full record.

=item * allow_squash_merge

A boolean. Whether pull requests can be squashed and merged. Only in the
full record.

=item * allow_update_branch

A boolean. Whether a pull request's head branch that is behind its base
branch can always be updated, even when it doesn't have to be up to
date to merge. Only in the full record.

=item * anonymous_access_enabled

A boolean. Whether people can use git without signing in. Only in the
full record.

=item * archive_url

A URL template for an archive of the repository, such as
C<https://api.github.com/repos/octocat/Hello-World/{archive_format}{/ref}>.
In the short record.

=item * archived

A boolean. Whether the repository is archived, which makes it read-only.

=item * assignees_url

A URL template for the repository's assignees. In the short record.

=item * blobs_url

A URL template for the repository's git blobs. In the short record.

=item * branches_url

A URL template for the repository's branches. In the short record.

=item * clone_url

A URL. The HTTPS URL to clone the repository with, such as
C<https://github.com/octocat/Hello-World.git>.

=item * code_of_conduct

A hash reference of the repository's code of conduct, with C<key>,
C<name>, C<url>, and C<html_url>.

=item * code_search_index_status

A hash reference of the status of GitHub's code search index for the
repository, with C<lexical_search_ok>, C<lexical_commit_sha>, and so
on.

=item * collaborators_url

A URL template for the repository's collaborators. In the short record.

=item * comments_url

A URL template for the repository's commit comments. In the short
record.

=item * commits_url

A URL template for the repository's commits. In the short record.

=item * compare_url

A URL template to compare two commits. In the short record.

=item * contents_url

A URL template for the repository's contents. In the short record.

=item * contributors_url

A URL. The API URL for the repository's contributors. In the short
record.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the repository was created.

=item * custom_properties

A hash reference of the custom properties the organization set on the
repository, each name to its value.

=item * default_branch

A string. The name of the default branch, such as C<main>.

=item * delete_branch_on_merge

A boolean. Whether GitHub deletes a pull request's head branch when the
pull request is merged.

=item * deployments_url

A URL. The API URL for the repository's deployments. In the short
record.

=item * description

A string. The repository's description, or C<undef> if it has none. In
the short record.

=item * disabled

A boolean. Whether GitHub has disabled the repository.

=item * downloads_url

A URL. The API URL for the repository's downloads. In the short record.

=item * events_url

A URL. The API URL for the repository's events. In the short record.

=item * fork

A boolean. Whether the repository is a fork. In the short record.

=item * forks

An integer. The same as C<forks_count>.

=item * forks_count

An integer. How many forks the repository has.

=item * forks_url

A URL. The API URL for the repository's forks. In the short record.

=item * full_name

A string. The owner and name, such as C<octocat/Hello-World>. In the
short record.

=item * git_commits_url

A URL template for the repository's git commit objects. In the short
record.

=item * git_refs_url

A URL template for the repository's git references. In the short
record.

=item * git_tags_url

A URL template for the repository's git tag objects. In the short
record.

=item * git_url

A URL. The C<git:> URL for the repository.

=item * has_discussions

A boolean. Whether discussions are on.

=item * has_downloads

A boolean. Whether downloads are on.

=item * has_issues

A boolean. Whether issues are on.

=item * has_pages

A boolean. Whether the repository has a GitHub Pages site.

=item * has_projects

A boolean. Whether projects are on.

=item * has_pull_requests

A boolean. Whether pull requests are on.

=item * has_wiki

A boolean. Whether the wiki is on.

=item * homepage

A URL. The website from the repository's settings, or C<undef>.

=item * hooks_url

A URL. The API URL for the repository's webhooks. In the short record.

=item * html_url

A URL. The repository's page on GitHub. In the short record.

=item * id

An integer. GitHub's unique identifier for the repository, which never
changes, even if the repository is renamed or moved. In the short
record.

=item * is_template

A boolean. Whether people can make new repositories from this one.

=item * issue_comment_url

A URL template for the repository's issue comments. In the short record.

=item * issue_events_url

A URL template for the repository's issue events. In the short record.

=item * issues_url

A URL template for the repository's issues. In the short record.

=item * keys_url

A URL template for the repository's deploy keys. In the short record.

=item * labels_url

A URL template for the repository's labels. In the short record.

=item * language

A string. The repository's main language, such as C<Perl>, or C<undef>
if GitHub found none.

=item * languages_url

A URL. The API URL for the repository's languages. In the short record.

=item * license

A hash reference of the repository's license, with C<key>, C<name>,
C<spdx_id>, C<url>, and C<node_id>, or C<undef> if GitHub found none.

=item * master_branch

A string. An old name for the default branch. Only in the full record.

=item * merge_commit_message

A string. What a merge commit's message is by default: C<PR_BODY>,
C<PR_TITLE>, or C<BLANK>. Only in the full record.

=item * merge_commit_title

A string. What a merge commit's title is by default: C<PR_TITLE> or
C<MERGE_MESSAGE>. Only in the full record.

=item * merges_url

A URL. The API URL to merge branches. In the short record.

=item * milestones_url

A URL template for the repository's milestones. In the short record.

=item * mirror_url

A URL. The repository this one mirrors, or C<undef> if it is not a
mirror.

=item * name

A string. The repository's name, such as C<Hello-World>. In the short
record.

=item * network_count

An integer. How many repositories are in the fork network.

=item * node_id

A string. GitHub's GraphQL identifier for the repository. In the short
record.

=item * notifications_url

A URL template for your notifications about the repository. In the
short record.

=item * open_issues

An integer. The same as C<open_issues_count>.

=item * open_issues_count

An integer. How many open issues and pull requests the repository has.

=item * organization

A L<Ghojo::Type::User>. The organization that owns the repository, or
C<undef> if a user owns it. Only in the full record.

=item * owner

A L<Ghojo::Type::User>. The user or organization that owns the
repository. In the short record.

=item * parent

A L<Ghojo::Type::Repository>. For a fork, the repository it was forked
from. Only in the full record.

=item * permissions

A hash reference of what you can do in the repository, with the
booleans C<admin>, C<maintain>, C<push>, C<triage>, and C<pull>.

=item * private

A boolean. Whether the repository is private. In the short record.

=item * pull_request_creation_policy

A string. Who can open pull requests: C<all> or C<collaborators_only>.

=item * pulls_url

A URL template for the repository's pull requests. In the short record.

=item * pushed_at

A L<Ghojo::Type::Value::DateTime>. When someone last pushed to the
repository.

=item * releases_url

A URL template for the repository's releases. In the short record.

=item * repo

A L<Ghojo::Type::Repository>. The repository that was starred. Only for
a starred repository with its star time.

=item * role_name

A string. The team's role in the repository, such as C<admin> or
C<read>. Only for a team's repository.

=item * security_and_analysis

A hash reference of the security features and whether each is on, such
as C<advanced_security> and C<secret_scanning>, each with a C<status>
of C<enabled> or C<disabled>. Only for people who administer the
repository.

=item * size

An integer. The size of the repository, in kilobytes.

=item * source

A L<Ghojo::Type::Repository>. For a fork, the repository at the root of
its fork network. Only in the full record.

=item * squash_merge_commit_message

A string. What a squash merge commit's message is by default:
C<PR_BODY>, C<COMMIT_MESSAGES>, or C<BLANK>. Only in the full record.

=item * squash_merge_commit_title

A string. What a squash merge commit's title is by default: C<PR_TITLE>
or C<COMMIT_OR_PR_TITLE>. Only in the full record.

=item * ssh_url

A string. The SSH address to clone the repository with, such as
C<git@github.com:octocat/Hello-World.git>.

=item * stargazers_count

An integer. How many users starred the repository.

=item * stargazers_url

A URL. The API URL for the users who starred the repository. In the
short record.

=item * starred_at

A L<Ghojo::Type::Value::DateTime>. When the repository was starred.
Only for a starred repository.

=item * statuses_url

A URL template for the repository's commit statuses. In the short
record.

=item * subscribers_count

An integer. How many users watch the repository.

=item * subscribers_url

A URL. The API URL for the users who watch the repository. In the short
record.

=item * subscription_url

A URL. The API URL for your subscription to the repository. In the
short record.

=item * svn_url

A URL. The Subversion URL for the repository.

=item * tags_url

A URL. The API URL for the repository's tags. In the short record.

=item * teams_url

A URL. The API URL for the teams with access to the repository. In the
short record.

=item * temp_clone_token

A string. When it isn't empty, a short-lived credential for read-only
git access to the repository. Treat it as a secret.

=item * template_repository

A L<Ghojo::Type::Repository>. The template the repository was made
from, or C<undef>. Only in the full record.

=item * topics

An array reference of the repository's topics, such as
C<[ 'octocat', 'api' ]>.

=item * trees_url

A URL template for the repository's git trees. In the short record.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the repository was last
updated.

=item * url

A URL. The repository's API URL. In the short record.

=item * use_squash_pr_title_as_default

A boolean. Whether a squash merge commit uses the pull request's title
by default. GitHub replaced it with C<squash_merge_commit_title>. Only
in the full record.

=item * visibility

A string. Who can see the repository: C<public>, C<private>, or
C<internal>.

=item * watchers

An integer. The same as C<watchers_count>.

=item * watchers_count

An integer. How many users starred the repository; GitHub's old name
for stars.

=item * web_commit_signoff_required

A boolean. Whether commits made on the web must be signed off.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * About repositories

L<https://docs.github.com/en/repositories/creating-and-managing-repositories/about-repositories>

=item * The REST endpoints for repositories

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository>, C<minimal-repository>, C<simple-repository>, C<full-repository>, C<team-repository>, and C<starred-repository> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
