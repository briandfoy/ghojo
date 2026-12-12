package Ghojo::Type::Runner::Label;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		name
		type
		);
	}

sub _required ( $class ) {
	qw(
		name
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

Ghojo::Type::Runner::Label - a label on a self-hosted runner

=head1 SYNOPSIS

	use Ghojo::Type::Runner::Label;

	my $label = Ghojo::Type::Runner::Label->new( {
		id   => 5,
		name => 'self-hosted',
		type => 'read-only',
		} );

	say $label->name;  # self-hosted
	say $label->type;  # read-only

=head1 DESCRIPTION

This represents a label on a self-hosted runner. A workflow job picks
the runners it runs on by their labels. Listing a runner's labels with
C</orgs/{org}/actions/runners/{runner_id}/labels> or
C</repos/{owner}/{repo}/actions/runners/{runner_id}/labels>, and
adding, setting, or removing them, returns a list of these, and each
L<Ghojo::Type::Runner> has its labels as these.

It comes from these API schemas:

=over 4

=item * C<runner-label>

=back

=over 4

=item * new( HASH_REF )

Create a new label from HASH_REF, a runner label as GitHub sends it.
It warns about each key that is not a runner label field and leaves
it out. If HASH_REF does not have C<name>, it warns and returns
nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The ID of the label.

=item * name

A string. The name of the label, such as C<self-hosted> or C<gpu>.

=item * type

One of C<read-only> or C<custom>. GitHub applies the C<read-only>
labels when the runner is set up; you add the C<custom> ones.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for self-hosted runners

L<https://docs.github.com/en/rest/actions/self-hosted-runners?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<runner-label> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
