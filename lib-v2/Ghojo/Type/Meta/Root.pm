package Ghojo::Type::Meta::Root;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		code_search_url
		commit_search_url
		current_user_authorizations_html_url
		current_user_repositories_url
		current_user_url
		emails_url
		emojis_url
		events_url
		feeds_url
		followers_url
		following_url
		gists_url
		issue_search_url
		issues_url
		keys_url
		label_search_url
		notifications_url
		organization_repositories_url
		organization_teams_url
		organization_url
		public_gists_url
		rate_limit_url
		repository_search_url
		repository_url
		starred_gists_url
		starred_url
		topic_search_url
		user_organizations_url
		user_repositories_url
		user_search_url
		user_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Meta::Root - the URL templates at the root of the API

=head1 SYNOPSIS

	use Ghojo::Type::Meta::Root;

	my $root = Ghojo::Type::Meta::Root->new( {
		current_user_url => 'https://api.github.com/user',
		repository_url   => 'https://api.github.com/repos/{owner}/{repo}',
		} );

	say $root->repository_url;  # https://api.github.com/repos/{owner}/{repo}

=head1 DESCRIPTION

This represents the root of GitHub's REST API: a URL template for each
of the main resources. A template is a URL with placeholders in braces,
such as C<{owner}> or C<{?type,page,per_page,sort}>, as RFC 6570
describes.

It comes from the C</> endpoint, and from these API schemas:

=over 4

=item * C<root>

=back

=over 4

=item * new( HASH_REF )

Create a new API root from HASH_REF, as GitHub sends it. It warns about
each key that is not an API root field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value, a URL template. A field
that GitHub did not send returns C<undef>.

=over 4

=item * code_search_url

Search code.

=item * commit_search_url

Search commits.

=item * current_user_authorizations_html_url

The web page of the apps the authenticated user has authorized.

=item * current_user_repositories_url

The authenticated user's repositories.

=item * current_user_url

The authenticated user.

=item * emails_url

The authenticated user's email addresses.

=item * emojis_url

The emojis GitHub knows.

=item * events_url

The public events.

=item * feeds_url

The feeds of the authenticated user.

=item * followers_url

The authenticated user's followers.

=item * following_url

The users the authenticated user follows.

=item * gists_url

The authenticated user's gists, or one gist.

=item * issue_search_url

Search issues and pull requests.

=item * issues_url

The issues assigned to the authenticated user.

=item * keys_url

The authenticated user's public SSH keys.

=item * label_search_url

Search the labels of a repository.

=item * notifications_url

The authenticated user's notifications.

=item * organization_repositories_url

An organization's repositories.

=item * organization_teams_url

An organization's teams.

=item * organization_url

An organization.

=item * public_gists_url

The public gists.

=item * rate_limit_url

The rate limit status.

=item * repository_search_url

Search repositories.

=item * repository_url

A repository.

=item * starred_gists_url

The gists the authenticated user has starred.

=item * starred_url

The repositories the authenticated user has starred.

=item * topic_search_url

Search topics.

=item * user_organizations_url

The authenticated user's organizations.

=item * user_repositories_url

A user's repositories.

=item * user_search_url

Search users.

=item * user_url

A user.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for meta data

L<https://docs.github.com/en/rest/meta/meta?apiVersion=2026-03-10>

=item * RFC 6570, URI Template

L<https://www.rfc-editor.org/rfc/rfc6570>

=item * GitHub's OpenAPI description of the REST API, which defines the C<root> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
