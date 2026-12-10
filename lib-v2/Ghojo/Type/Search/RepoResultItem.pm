package Ghojo::Type::Search::RepoResultItem;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::License;

sub _accepts ( $class ) {
	qw(
		allow_auto_merge
		allow_forking
		allow_merge_commit
		allow_rebase_merge
		allow_squash_merge
		archive_url
		archived
		assignees_url
		blobs_url
		branches_url
		clone_url
		collaborators_url
		comments_url
		commits_url
		compare_url
		contents_url
		contributors_url
		created_at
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
		merges_url
		milestones_url
		mirror_url
		name
		node_id
		notifications_url
		open_issues
		open_issues_count
		owner
		permissions
		private
		pull_request_creation_policy
		pulls_url
		pushed_at
		releases_url
		score
		size
		ssh_url
		stargazers_count
		stargazers_url
		statuses_url
		subscribers_url
		subscription_url
		svn_url
		tags_url
		teams_url
		temp_clone_token
		text_matches
		topics
		trees_url
		updated_at
		url
		visibility
		watchers
		watchers_count
		web_commit_signoff_required
		);
	}

sub _user_fields ( $class ) { qw(owner) }

sub _datetime_fields ( $class ) { qw(created_at pushed_at updated_at) }

sub _validate ( $self ) {
	$self->{license} = Ghojo::Type::License->new( $self->{license} ) if defined $self->{license};
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Search::RepoResultItem - a repository that matched a repository search

=head1 SYNOPSIS

	use Ghojo::Type::Search::RepoResultItem;

	my $item = Ghojo::Type::Search::RepoResultItem->new( {
		name      => 'ghojo',
		full_name => 'briandfoy/ghojo',
		score     => 1,
		} );

	say $item->full_name;  # briandfoy/ghojo

=head1 DESCRIPTION

This represents one repository that matched a repository search, with
how well it matched. The C</search/repositories> endpoint sends a list
of them.

It comes from these API schemas:

=over 4

=item * C<repo-search-result-item>

=back

=over 4

=item * new( HASH_REF )

Create a new repository search result from HASH_REF, one item as GitHub
sends it. It warns about each key that is not a repository search
result field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

Many fields are API URL templates, with placeholders such as
C<{/number}> or C<{+path}> to fill in.

=over 4

=item * allow_auto_merge

A boolean. Whether pull requests can merge on their own once they pass
their checks.

=item * allow_forking

A boolean. Whether people can fork the repository.

=item * allow_merge_commit

A boolean. Whether pull requests can merge with a merge commit.

=item * allow_rebase_merge

A boolean. Whether pull requests can merge by rebasing.

=item * allow_squash_merge

A boolean. Whether pull requests can merge by squashing.

=item * archive_url

A string. The API URL template for an archive of the repository.

=item * archived

A boolean. Whether the repository is archived.

=item * assignees_url

A string. The API URL template for the repository's assignees.

=item * blobs_url

A string. The API URL template for the repository's git blobs.

=item * branches_url

A string. The API URL template for the repository's branches.

=item * clone_url

A string. The HTTPS URL to clone the repository.

=item * collaborators_url

A string. The API URL template for the repository's collaborators.

=item * comments_url

A string. The API URL template for the repository's commit comments.

=item * commits_url

A string. The API URL template for the repository's commits.

=item * compare_url

A string. The API URL template to compare two commits.

=item * contents_url

A string. The API URL template for the repository's files.

=item * contributors_url

A URL. The API URL for the repository's contributors.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the repository was created.

=item * default_branch

A string. The name of the default branch.

=item * delete_branch_on_merge

A boolean. Whether GitHub deletes a pull request's branch when it
merges.

=item * deployments_url

A URL. The API URL for the repository's deployments.

=item * description

A string. The repository's description, or C<undef>.

=item * disabled

A boolean. Whether the repository is disabled.

=item * downloads_url

A URL. The API URL for the repository's downloads.

=item * events_url

A URL. The API URL for the repository's events.

=item * fork

A boolean. Whether the repository is a fork.

=item * forks

An integer. How many forks the repository has.

=item * forks_count

An integer. How many forks the repository has.

=item * forks_url

A URL. The API URL for the repository's forks.

=item * full_name

A string. The owner and name, such as C<briandfoy/ghojo>.

=item * git_commits_url

A string. The API URL template for the repository's git commits.

=item * git_refs_url

A string. The API URL template for the repository's git refs.

=item * git_tags_url

A string. The API URL template for the repository's git tags.

=item * git_url

A string. The C<git:> URL to clone the repository.

=item * has_discussions

A boolean. Whether the repository has discussions.

=item * has_downloads

A boolean. Whether the repository has downloads.

=item * has_issues

A boolean. Whether the repository has issues.

=item * has_pages

A boolean. Whether the repository has a GitHub Pages site.

=item * has_projects

A boolean. Whether the repository has projects.

=item * has_pull_requests

A boolean. Whether the repository takes pull requests.

=item * has_wiki

A boolean. Whether the repository has a wiki.

=item * homepage

A URL. The repository's home page, or C<undef>.

=item * hooks_url

A URL. The API URL for the repository's webhooks.

=item * html_url

A URL. The repository's web page.

=item * id

An integer. GitHub's unique identifier for the repository.

=item * is_template

A boolean. Whether the repository is a template for new repositories.

=item * issue_comment_url

A string. The API URL template for the repository's issue comments.

=item * issue_events_url

A string. The API URL template for the repository's issue events.

=item * issues_url

A string. The API URL template for the repository's issues.

=item * keys_url

A string. The API URL template for the repository's deploy keys.

=item * labels_url

A string. The API URL template for the repository's labels.

=item * language

A string. The repository's main programming language, or C<undef>.

=item * languages_url

A URL. The API URL for the repository's languages.

=item * license

A L<Ghojo::Type::License>. The license GitHub detected in the
repository, or C<undef> if it detected none.

=item * master_branch

A string. An older name for the default branch.

=item * merges_url

A URL. The API URL to merge branches.

=item * milestones_url

A string. The API URL template for the repository's milestones.

=item * mirror_url

A URL. The URL the repository mirrors, or C<undef>.

=item * name

A string. The repository's name.

=item * node_id

A string. GitHub's GraphQL identifier for the repository.

=item * notifications_url

A string. The API URL template for the repository's notifications.

=item * open_issues

An integer. How many open issues the repository has.

=item * open_issues_count

An integer. How many open issues the repository has.

=item * owner

A L<Ghojo::Type::User>. The account that owns the repository, or
C<undef>.

=item * permissions

A hash of what the authenticated user can do in the repository:
C<admin>, C<maintain>, C<push>, C<triage>, and C<pull>, each a boolean.

=item * private

A boolean. Whether the repository is private.

=item * pull_request_creation_policy

A string. Who can create pull requests: C<all> or
C<collaborators_only>.

=item * pulls_url

A string. The API URL template for the repository's pull requests.

=item * pushed_at

A L<Ghojo::Type::Value::DateTime>. When someone last pushed to the
repository.

=item * releases_url

A string. The API URL template for the repository's releases.

=item * score

A number. How well the repository matched the query.

=item * size

An integer. The size of the repository in kilobytes.

=item * ssh_url

A string. The SSH URL to clone the repository.

=item * stargazers_count

An integer. How many people starred the repository.

=item * stargazers_url

A URL. The API URL for the people who starred the repository.

=item * statuses_url

A string. The API URL template for the repository's commit statuses.

=item * subscribers_url

A URL. The API URL for the people watching the repository.

=item * subscription_url

A URL. The API URL for the authenticated user's subscription to the
repository.

=item * svn_url

A URL. The Subversion URL of the repository.

=item * tags_url

A URL. The API URL for the repository's tags.

=item * teams_url

A URL. The API URL for the teams with access to the repository.

=item * temp_clone_token

A string. A credential that gives read-only git access to the
repository for five minutes. Keep it out of logs.

=item * text_matches

A list of hashes, one for each matching fragment, each with
C<object_url>, C<object_type>, C<property>, C<fragment>, and
C<matches>. GitHub sends it only when the request asks for the
C<text-match> media type.

=item * topics

A list of strings, the repository's topics.

=item * trees_url

A string. The API URL template for the repository's git trees.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the repository last changed.

=item * url

A URL. The API URL for the repository.

=item * visibility

A string. C<public>, C<private>, or C<internal>.

=item * watchers

An integer. How many people starred the repository.

=item * watchers_count

An integer. How many people starred the repository.

=item * web_commit_signoff_required

A boolean. Whether commits made on the web must have a sign-off.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::License>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * Searching for repositories

L<https://docs.github.com/en/search-github/searching-on-github/searching-for-repositories>

=item * The REST endpoints for search

L<https://docs.github.com/en/rest/search/search?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repo-search-result-item> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
