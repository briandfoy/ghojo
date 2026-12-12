package Ghojo::Type::Repository::PullRequest::ReviewRequest;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Organization::Team;
use Ghojo::Type::User;

sub _accepts ( $class ) {
	qw(
		teams
		users
		);
	}

sub _required ( $class ) {
	qw(
		teams
		users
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

Ghojo::Type::Repository::PullRequest::ReviewRequest - the users and teams asked to review a pull request

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::ReviewRequest;

	my $request = Ghojo::Type::Repository::PullRequest::ReviewRequest->new( {
		users => [ { login => 'octocat', id => 1 } ],
		teams => [ { name => 'Justice League', slug => 'justice-league' } ],
		} );

	say $_->login foreach $request->users->@*;  # octocat
	say $_->slug  foreach $request->teams->@*;  # justice-league

=head1 DESCRIPTION

This represents the users and teams that someone has asked to review a
pull request and that haven't reviewed it yet. Listing them with
C</repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<pull-request-review-request>

=back

=over 4

=item * new( HASH_REF )

Create a new review request from HASH_REF, a review request as GitHub
sends it. It warns about each key that is not a review request field
and leaves it out. If HASH_REF does not have one of C<teams> or
C<users>, it warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{users} = [ map { Ghojo::Type::User->new( $_ ) } $data{users}->@* ]
		if defined $data{users};

	$data{teams} = [ map { Ghojo::Type::Organization::Team->new( $_ ) } $data{teams}->@* ]
		if defined $data{teams};

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * teams

An array reference of L<Ghojo::Type::Organization::Team> objects,
possibly empty. The teams asked to review the pull request.

=item * users

An array reference of L<Ghojo::Type::User> objects, possibly empty.
The users asked to review the pull request.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * Requesting a pull request review

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/requesting-a-pull-request-review>

=item * The REST endpoints for review requests

L<https://docs.github.com/en/rest/pulls/review-requests?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-review-request> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
