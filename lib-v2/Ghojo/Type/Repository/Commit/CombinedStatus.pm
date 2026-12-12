package Ghojo::Type::Repository::Commit::CombinedStatus;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		commit_url
		repository
		sha
		state
		statuses
		total_count
		url
		);
	}

sub _required ( $class ) {
	qw(
		commit_url
		repository
		sha
		state
		statuses
		total_count
		url
		);
	}

sub _repository_fields ( $class ) { qw(repository) }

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

Ghojo::Type::Repository::Commit::CombinedStatus - the combined status for a ref

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Commit::CombinedStatus;

	my $combined = Ghojo::Type::Repository::Commit::CombinedStatus->new( $hash_from_json );

	say $combined->state;        # success
	say $combined->total_count;  # 2

	foreach my $status ( $combined->statuses->@* ) {
		say "$status->{context}: $status->{state}";
		}

=head1 DESCRIPTION

This represents the combined status of a commit: one overall state
made from the latest status in each context, along with those latest
statuses. Getting the status of a ref with
C</repos/{owner}/{repo}/commits/{ref}/status> returns one of these.

The overall C<state> is C<failure> if any context reports C<error> or
C<failure>, C<pending> if there are no statuses or a context reports
C<pending>, and C<success> if the latest status in every context is
C<success>.

It comes from these API schemas:

=over 4

=item * C<combined-commit-status>

=back

=over 4

=item * new( HASH_REF )

Create a new combined status from HASH_REF, a combined status as
GitHub sends it. It warns about each key that is not a combined status
field and leaves it out. C<repository> comes back as a
L<Ghojo::Type::Repository>. A field that is C<undef> stays C<undef>.
HASH_REF itself is not changed.

If HASH_REF does not have one of C<commit_url>, C<repository>, C<sha>,
C<state>, C<statuses>, C<total_count>, or C<url>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * commit_url

A URL. The API URL of the commit.

=item * repository

A L<Ghojo::Type::Repository>. The repository, in its short form.

=item * sha

A string. The SHA of the commit.

=item * state

A string, one of C<failure>, C<pending>, or C<success>. The overall
state of the commit.

=item * statuses

An array reference of hash references, the latest status in each
context. Each has the keys C<id>, C<node_id>, C<state>, C<context>,
C<description>, C<target_url>, C<avatar_url>, C<url>, C<created_at>,
C<updated_at>, and C<required>. C<description>, C<target_url>,
C<avatar_url>, and C<required> may be C<undef>.

=item * total_count

An integer. The number of statuses.

=item * url

A URL. The API URL of this combined status.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for commit statuses

L<https://docs.github.com/en/rest/commits/statuses?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<combined-commit-status> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
