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

=encoding utf8

=head1 NAME

Ghojo::Type::Repository - a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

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

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * allow_auto_merge

A boolean. Whether to allow Auto-merge to be used on pull requests. Only in C<repository>, C<nullable-repository>, C<full-repository>, C<team-repository>.

=item * allow_forking

A boolean. Whether to allow forking this repo. Not in C<simple-repository>, C<starred-repository>.

=item * allow_merge_commit

A boolean. Whether to allow merge commits for pull requests. Only in C<repository>, C<nullable-repository>, C<full-repository>, C<team-repository>.

=item * allow_rebase_merge

A boolean. Whether to allow rebase merges for pull requests. Only in C<repository>, C<nullable-repository>, C<full-repository>, C<team-repository>.

=item * allow_squash_merge

A boolean. Whether to allow squash merges for pull requests. Only in C<repository>, C<nullable-repository>, C<full-repository>, C<team-repository>.

=item * allow_update_branch

A boolean. Whether or not a pull request head branch that is behind its base branch can always be updated even if it is not required to be up to date before merging. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * anonymous_access_enabled

A boolean. Whether anonymous git access is enabled for this repository. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * archive_url

A string. Not in C<starred-repository>.

=item * archived

A boolean. Whether the repository is archived. Not in C<simple-repository>, C<starred-repository>.

=item * assignees_url

A string. Not in C<starred-repository>.

=item * blobs_url

A string. Not in C<starred-repository>.

=item * branches_url

A string. Not in C<starred-repository>.

=item * clone_url

A string. Not in C<simple-repository>, C<starred-repository>.

=item * code_of_conduct

A L<Ghojo::Type::CodeOfConduct>. Code Of Conduct. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<full-repository>.

=item * code_search_index_status

An object. The status of the code search index for this repository. Only in C<repository>, C<nullable-repository>.

=item * collaborators_url

A string. Not in C<starred-repository>.

=item * comments_url

A string. Not in C<starred-repository>.

=item * commits_url

A string. Not in C<starred-repository>.

=item * compare_url

A string. Not in C<starred-repository>.

=item * contents_url

A string. Not in C<starred-repository>.

=item * contributors_url

A URL. Not in C<starred-repository>.

=item * created_at

A timestamp. Not in C<simple-repository>, C<starred-repository>.

=item * custom_properties

An object. The custom properties that were defined for the repository. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<full-repository>.

=item * default_branch

A string. The default branch of the repository. Not in C<simple-repository>, C<starred-repository>.

=item * delete_branch_on_merge

A boolean. Whether to delete head branches when pull requests are merged. Not in C<simple-repository>, C<starred-repository>.

=item * deployments_url

A URL. Not in C<starred-repository>.

=item * description

A string. Not in C<starred-repository>.

=item * disabled

A boolean. Returns whether or not this repository disabled. Not in C<simple-repository>, C<starred-repository>.

=item * downloads_url

A URL. Not in C<starred-repository>.

=item * events_url

A URL. Not in C<starred-repository>.

=item * fork

A boolean. Not in C<starred-repository>.

=item * forks

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * forks_count

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * forks_url

A URL. Not in C<starred-repository>.

=item * full_name

A string. Not in C<starred-repository>.

=item * git_commits_url

A string. Not in C<starred-repository>.

=item * git_refs_url

A string. Not in C<starred-repository>.

=item * git_tags_url

A string. Not in C<starred-repository>.

=item * git_url

A string. Not in C<simple-repository>, C<starred-repository>.

=item * has_discussions

A boolean. Whether discussions are enabled. Not in C<simple-repository>, C<team-repository>, C<starred-repository>.

=item * has_downloads

A boolean. Whether downloads are enabled. Not in C<simple-repository>, C<starred-repository>.

=item * has_issues

A boolean. Whether issues are enabled. Not in C<simple-repository>, C<starred-repository>.

=item * has_pages

A boolean. Not in C<simple-repository>, C<starred-repository>.

=item * has_projects

A boolean. Whether projects are enabled. Not in C<simple-repository>, C<starred-repository>.

=item * has_pull_requests

A boolean. Whether pull requests are enabled. Not in C<simple-repository>, C<team-repository>, C<starred-repository>.

=item * has_wiki

A boolean. Whether the wiki is enabled. Not in C<simple-repository>, C<starred-repository>.

=item * homepage

A URL. Not in C<simple-repository>, C<starred-repository>.

=item * hooks_url

A URL. Not in C<starred-repository>.

=item * html_url

A URL. Not in C<starred-repository>.

=item * id

An integer. Unique identifier of the repository. Not in C<starred-repository>.

=item * is_template

A boolean. Whether this repository acts as a template that can be used to generate new repositories. Not in C<simple-repository>, C<starred-repository>.

=item * issue_comment_url

A string. Not in C<starred-repository>.

=item * issue_events_url

A string. Not in C<starred-repository>.

=item * issues_url

A string. Not in C<starred-repository>.

=item * keys_url

A string. Not in C<starred-repository>.

=item * labels_url

A string. Not in C<starred-repository>.

=item * language

A string. Not in C<simple-repository>, C<starred-repository>.

=item * languages_url

A URL. Not in C<starred-repository>.

=item * license

A L<Ghojo::Type::License>. License Simple. Not in C<simple-repository>, C<starred-repository>.

=item * master_branch

A string. Only in C<repository>, C<nullable-repository>, C<full-repository>, C<team-repository>.

=item * merge_commit_message

One of C<PR_BODY>, C<PR_TITLE>, C<BLANK>. The default value for a merge commit message. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * merge_commit_title

One of C<PR_TITLE>, C<MERGE_MESSAGE>. The default value for a merge commit title. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * merges_url

A URL. Not in C<starred-repository>.

=item * milestones_url

A string. Not in C<starred-repository>.

=item * mirror_url

A URL. Not in C<simple-repository>, C<starred-repository>.

=item * name

A string. The name of the repository. Not in C<starred-repository>.

=item * network_count

An integer. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<full-repository>, C<team-repository>.

=item * node_id

A string. Not in C<starred-repository>.

=item * notifications_url

A string. Not in C<starred-repository>.

=item * open_issues

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * open_issues_count

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * organization

A L<Ghojo::Type::User>. A GitHub user. Only in C<full-repository>.

=item * owner

A L<Ghojo::Type::User>. A GitHub user. Not in C<starred-repository>.

=item * parent

A L<Ghojo::Type::Repository>. A repository on GitHub. Only in C<full-repository>.

=item * permissions

An object. Not in C<simple-repository>, C<starred-repository>.

=item * private

A boolean. Whether the repository is private or public. Not in C<starred-repository>.

=item * pull_request_creation_policy

One of C<all>, C<collaborators_only>. The policy controlling who can create pull requests: all or collaborators_only. Not in C<simple-repository>, C<team-repository>, C<starred-repository>.

=item * pulls_url

A string. Not in C<starred-repository>.

=item * pushed_at

A timestamp. Not in C<simple-repository>, C<starred-repository>.

=item * releases_url

A string. Not in C<starred-repository>.

=item * repo

A L<Ghojo::Type::Repository>. A repository on GitHub. Only in C<starred-repository>.

=item * role_name

A string. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<team-repository>.

=item * security_and_analysis

An object. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<full-repository>.

=item * size

An integer. The size of the repository, in kilobytes. Not in C<simple-repository>, C<starred-repository>.

=item * source

A L<Ghojo::Type::Repository>. A repository on GitHub. Only in C<full-repository>.

=item * squash_merge_commit_message

One of C<PR_BODY>, C<COMMIT_MESSAGES>, C<BLANK>. The default value for a squash merge commit message: - C<PR_BODY> - default to the pull request's body. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * squash_merge_commit_title

One of C<PR_TITLE>, C<COMMIT_OR_PR_TITLE>. The default value for a squash merge commit title: - C<PR_TITLE> - default to the pull request's title. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * ssh_url

A string. Not in C<simple-repository>, C<starred-repository>.

=item * stargazers_count

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * stargazers_url

A URL. Not in C<starred-repository>.

=item * starred_at

A string. Only in C<repository>, C<nullable-repository>, C<starred-repository>.

=item * statuses_url

A string. Not in C<starred-repository>.

=item * subscribers_count

An integer. Only in C<minimal-repository>, C<nullable-minimal-repository>, C<full-repository>, C<team-repository>.

=item * subscribers_url

A URL. Not in C<starred-repository>.

=item * subscription_url

A URL. Not in C<starred-repository>.

=item * svn_url

A URL. Not in C<simple-repository>, C<starred-repository>.

=item * tags_url

A URL. Not in C<starred-repository>.

=item * teams_url

A URL. Not in C<starred-repository>.

=item * temp_clone_token

A string. When present and non-empty, a temporary credential for read-only Git access to this repository. Not in C<simple-repository>, C<starred-repository>.

=item * template_repository

A L<Ghojo::Type::Repository>. A repository on GitHub. Only in C<full-repository>.

=item * topics

A list of string. Not in C<simple-repository>, C<starred-repository>.

=item * trees_url

A string. Not in C<starred-repository>.

=item * updated_at

A timestamp. Not in C<simple-repository>, C<starred-repository>.

=item * url

A URL. Not in C<starred-repository>.

=item * use_squash_pr_title_as_default

A boolean. Whether a squash merge commit can use the pull request title as default. Only in C<repository>, C<nullable-repository>, C<full-repository>.

=item * visibility

A string. The repository visibility: public, private, or internal. Not in C<simple-repository>, C<starred-repository>.

=item * watchers

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * watchers_count

An integer. Not in C<simple-repository>, C<starred-repository>.

=item * web_commit_signoff_required

A boolean. Whether to require contributors to sign off on web-based commits. Not in C<simple-repository>, C<starred-repository>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::CodeOfConduct>

=item * L<Ghojo::Type::License>

=item * L<Ghojo::Type::User>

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
