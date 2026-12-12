package Ghojo::Type::Repository::Traffic;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	foreach my $field ( qw(clones views) ) {
		next unless defined $data{$field};
		$data{$field} = [ map { $class->new( $_ ) } $data{$field}->@* ];
		}

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		clones
		count
		timestamp
		uniques
		views
		);
	}

sub _required ( $class ) {
	qw(
		count
		uniques
		);
	}

sub _datetime_fields ( $class ) { qw(timestamp) }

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

Ghojo::Type::Repository::Traffic - repository views or clones over time

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Traffic;

	my $traffic = Ghojo::Type::Repository::Traffic->new( {
		count   => 14850,
		uniques => 3782,
		views   => [
			{ timestamp => '2016-10-10T00:00:00Z', count => 440, uniques => 143 },
			{ timestamp => '2016-10-11T00:00:00Z', count => 1308, uniques => 414 },
			],
		} );

	say $traffic->count;                  # 14850
	say $traffic->views->[0]->uniques;    # 143

=head1 DESCRIPTION

This represents how many times people viewed or cloned a repository
in the last 14 days, in all and for each day or week.
C</repos/{owner}/{repo}/traffic/views> returns one with C<views>, and
C</repos/{owner}/{repo}/traffic/clones> returns one with C<clones>.
Each entry in those lists is also one of these, with a C<timestamp>
for the UTC midnight that starts its day or week.

It comes from these API schemas:

=over 4

=item * C<view-traffic>

=item * C<clone-traffic>

=item * C<traffic>, for each entry in C<views> or C<clones>

=back

=over 4

=item * new( HASH_REF )

Create new traffic from HASH_REF, the traffic as GitHub sends it. It
warns about each key that is not a traffic field and leaves it out.
If HASH_REF does not have one of C<count> or C<uniques>, it warns and
returns nothing. An entry in C<views> or C<clones> that does not have
them is left out of its list, with a warning.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * clones

An array reference of L<Ghojo::Type::Repository::Traffic>, one for
each day or week. Only in the clones traffic.

=item * count

An integer. The number of views or clones.

=item * timestamp

A L<Ghojo::Type::Value::DateTime>. The start of the day or week. Only
in an entry of C<views> or C<clones>.

=item * uniques

An integer. The number of different people who viewed or cloned the
repository.

=item * views

An array reference of L<Ghojo::Type::Repository::Traffic>, one for
each day or week. Only in the views traffic.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository traffic

L<https://docs.github.com/en/rest/metrics/traffic?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<view-traffic>, C<clone-traffic>, and C<traffic> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
