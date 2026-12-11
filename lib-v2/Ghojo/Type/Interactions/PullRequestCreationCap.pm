package Ghojo::Type::Interactions::PullRequestCreationCap;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		enabled
		include_drafts
		max_open_pull_requests
		);
	}

sub _required ( $class ) {
	qw(
		enabled
		include_drafts
		max_open_pull_requests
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

Ghojo::Type::Interactions::PullRequestCreationCap - the cap on how many open pull requests a user may have

=head1 SYNOPSIS

	use Ghojo::Type::Interactions::PullRequestCreationCap;

	my $cap = Ghojo::Type::Interactions::PullRequestCreationCap->new( {
		enabled                => true,
		max_open_pull_requests => 1,
		include_drafts         => true,
		} );

	say $cap->max_open_pull_requests;  # 1

=head1 DESCRIPTION

This represents the pull request creation cap of an organization or a
repository: whether it is on, how many open pull requests one user may
have at a time, and whether drafts count. Getting or updating the cap
with C</orgs/{org}/interaction-limits/pulls/creation-cap> or
C</repos/{owner}/{repo}/interaction-limits/pulls/creation-cap> returns
one of these.

It comes from these API schemas:

=over 4

=item * inline response of C<interactions/get-pull-request-creation-cap-for-org>

=item * inline response of C<interactions/update-pull-request-creation-cap-for-org>

=item * inline response of C<interactions/get-pull-request-creation-cap-for-repo>

=item * inline response of C<interactions/update-pull-request-creation-cap-for-repo>

=back

=over 4

=item * new( HASH_REF )

Create a new pull request creation cap from HASH_REF, a cap as GitHub
sends it. It warns about each key that is not a cap field and leaves it
out. If HASH_REF does not have one of C<enabled>, C<include_drafts>, or
C<max_open_pull_requests>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * enabled

A boolean. Whether the cap is on.

=item * include_drafts

A boolean. Whether draft pull requests count toward the cap.

=item * max_open_pull_requests

An integer from 1 to 1000. The most open pull requests one user may
have at a time.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for organization interactions

L<https://docs.github.com/en/rest/interactions/orgs?apiVersion=2026-03-10>

=item * The REST endpoints for repository interactions

L<https://docs.github.com/en/rest/interactions/repos?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines these inline schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
