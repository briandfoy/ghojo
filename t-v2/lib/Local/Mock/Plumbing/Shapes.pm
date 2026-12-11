package Local::Mock::Plumbing::Shapes;
use v5.40;

my @parameters = ( { name => 'scenario', in => 'path', type => 'string', required => true } );

my %common = (
	method      => 'GET',
	parameters  => \@parameters,
	pages       => false,
	list_key    => undef,
	media_types => [ 'application/json' ],
	scopes      => [],
	);

my %Endpoints = (
	'shapes/object' => {
		%common,
		path    => '/shapes/object/{scenario}',
		success => [ 200, 201, 202 ],
		returns => 'Ghojo::Type::User',
		},
	'shapes/list-key' => {
		%common,
		path     => '/shapes/list-key/{scenario}',
		success  => [ 200 ],
		list_key => 'items',
		returns  => 'Ghojo::Type::User',
		},
	'shapes/strings' => {
		%common,
		path    => '/shapes/strings/{scenario}',
		success => [ 200 ],
		list    => true,
		returns => 'Ghojo::Type::Value::String',
		},
	'shapes/map' => {
		%common,
		path    => '/shapes/map/{scenario}',
		success => [ 200 ],
		map     => true,
		returns => 'Ghojo::Type::Emoji',
		},
	'shapes/raw' => {
		%common,
		path        => '/shapes/raw/{scenario}',
		success     => [ 200 ],
		media_types => [ 'text/plain' ],
		returns     => 'Ghojo::Type::Value::Raw',
		},
	'shapes/empty-object' => {
		%common,
		path    => '/shapes/empty-object/{scenario}',
		success => [ 200 ],
		returns => 'empty_object',
		},
	'shapes/no-content' => {
		%common,
		path        => '/shapes/no-content/{scenario}',
		success     => [ 200, 204, 205 ],
		media_types => [],
		returns     => undef,
		},
	'shapes/not-modified' => {
		%common,
		path        => '/shapes/not-modified/{scenario}',
		success     => [ 200, 304 ],
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::User',
		},
	'shapes/boolean' => {
		%common,
		path        => '/shapes/boolean/{scenario}',
		success     => [ 204, 404 ],
		media_types => [],
		returns     => 'boolean',
		},
	'shapes/download' => {
		%common,
		path        => '/shapes/download/{scenario}',
		success     => [ 302 ],
		media_types => [],
		returns     => 'Ghojo::Type::Download',
		},
	'shapes/redirect' => {
		%common,
		path    => '/shapes/redirect/{scenario}',
		success => [ 200, 301 ],
		returns => 'Ghojo::Type::User',
		},
	);

=encoding utf8

=head1 NAME

Local::Mock::Plumbing::Shapes - test-only endpoints, one per response shape

=head1 SYNOPSIS

	use Local::Mock::Plumbing::Shapes;

	my $endpoint = Local::Mock::Plumbing::Shapes->endpoints->{'shapes/object'};

=head1 DESCRIPTION

This is an endpoint table like the C<Ghojo::Plumbing::> ones, but its
entries aren't GitHub's. Each is made for one kind of response that
L<Ghojo::Engine> handles: a single object, a list under a key, a list
of plain strings, a map, a raw body, an empty object, no body, a 304,
a boolean, a download, and a 301 listed as a success. Each sends
C<GET /shapes/NAME/{scenario}> and takes one path value, C<scenario>,
so a test against the mock GitHub app chooses the response with it.

L<Local::Mock::Porcelain::Shapes> gives L<Ghojo> a method for each,
such as C<shapes_object>.

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference keyed by the entry names,
such as C<shapes/object>.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head1 SEE ALSO

=over 4

=item * L<Local::Mock::Porcelain::Shapes>

=item * L<Local::Mock::GitHub>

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

__PACKAGE__;
