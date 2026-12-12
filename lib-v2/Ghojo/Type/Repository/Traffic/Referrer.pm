package Ghojo::Type::Repository::Traffic::Referrer;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		count
		referrer
		uniques
		);
	}

sub _required ( $class ) {
	qw(
		count
		referrer
		uniques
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

Ghojo::Type::Repository::Traffic::Referrer - the visits to a repository from one referring site

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Traffic::Referrer;

	my $referrer = Ghojo::Type::Repository::Traffic::Referrer->new( {
		referrer => 'Google',
		count    => 4,
		uniques  => 3,
		} );

	say $referrer->referrer;  # Google
	say $referrer->count;     # 4

=head1 DESCRIPTION

This represents one of the ten sites that sent the most visitors to a
repository in the last 14 days, with how many visits came from it.
C</repos/{owner}/{repo}/traffic/popular/referrers> returns a list of
these.

It comes from these API schemas:

=over 4

=item * C<referrer-traffic>

=back

=over 4

=item * new( HASH_REF )

Create a new referrer from HASH_REF, a referrer as GitHub sends it. It
warns about each key that is not a referrer field and leaves it out.
If HASH_REF does not have one of C<count>, C<referrer>, or C<uniques>,
it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * count

An integer. The number of visits from the site.

=item * referrer

A string. The site the visitors came from, such as C<Google> or
C<github.com>.

=item * uniques

An integer. The number of different people who came from the site.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository traffic

L<https://docs.github.com/en/rest/metrics/traffic?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<referrer-traffic> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
