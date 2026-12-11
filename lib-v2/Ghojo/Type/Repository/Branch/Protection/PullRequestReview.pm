package Ghojo::Type::Repository::Branch::Protection::PullRequestReview;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		bypass_pull_request_allowances
		dismiss_stale_reviews
		dismissal_restrictions
		require_code_owner_reviews
		require_last_push_approval
		required_approving_review_count
		url
		);
	}

sub _required ( $class ) {
	qw(
		dismiss_stale_reviews
		require_code_owner_reviews
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch::Protection::PullRequestReview - a branch's required pull request review settings

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Protection::PullRequestReview;

	my $reviews = Ghojo::Type::Repository::Branch::Protection::PullRequestReview->new( {
		url                             => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_pull_request_reviews',
		dismiss_stale_reviews           => true,
		require_code_owner_reviews      => true,
		required_approving_review_count => 2,
		} );

	say $reviews->required_approving_review_count;  # 2

=head1 DESCRIPTION

This represents the pull request reviews a protected branch requires
before a pull request can merge. Getting them with
C</repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews>
returns one of these, and so does updating them at the same path.

It comes from these API schemas:

=over 4

=item * C<protected-branch-pull-request-review>

=back

=over 4

=item * new( HASH_REF )

Create a new set of review settings from HASH_REF, the settings as
GitHub sends them. It warns about each key that is not a review
settings field and leaves it out. If HASH_REF does not have one of
C<dismiss_stale_reviews> or C<require_code_owner_reviews>, it warns
and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * bypass_pull_request_allowances

A hash reference. The users, teams, and apps that may skip the pull
request requirements, with the keys C<users>, C<teams>, and C<apps>,
each an array reference of hash references.

=item * dismiss_stale_reviews

A boolean. Whether a new push dismisses the approving reviews.

=item * dismissal_restrictions

A hash reference. The users, teams, and apps that may dismiss
reviews, with the keys C<users>, C<teams>, and C<apps>, each an array
reference of hash references, and the API URLs C<url>, C<users_url>,
and C<teams_url>.

=item * require_code_owner_reviews

A boolean. Whether a code owner must approve the pull request.

=item * require_last_push_approval

A boolean. Whether someone other than the person who made the most
recent push must approve it.

=item * required_approving_review_count

An integer from 0 to 6. How many approving reviews the pull request
needs.

=item * url

A string. The API URL of the settings, such as
C<https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_pull_request_reviews>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for protected branches

L<https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<protected-branch-pull-request-review> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
