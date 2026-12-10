#!perl

=encoding utf8

=head1 NAME

credentials.t - test Ghojo::Plumbing::Credentials

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Credentials>. Nothing contacts GitHub: a real call
would revoke real credentials.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Credentials';

my %implemented = (
	'credentials/revoke' => [ 'POST /credentials/revoke', 'empty_object' ],
	);

my %posts = (
	'credentials/revoke' => {
		success  => [ 202 ],
		body     => [ qw(credentials) ],
		required => [ qw(credentials) ],
		scopes   => [],
		},
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has the 1 operation whose C<operationId> starts with
C<credentials/>, and it isn't a stub.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 1, 'has 1 operation';
	is scalar( grep { ! m{\Acredentials/} } @operations ), 0, 'every one is a credentials operation';
	is scalar( grep { $class->endpoints->{$_}{stub} } @operations ), 0, 'none is a stub';
	};

=item * implemented

The implemented operation has its method and path, every key of a full
entry, the type it returns, and a C<credentials> doc link pinned to the
API version. It returns C<empty_object>, since GitHub's 202 body is
C<{}>.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/credentials/revoke\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Revoking credentials succeeds with a 202, because GitHub does the work
later.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %posts ) {
		is_deeply $class->endpoints->{$id}{success}, $posts{$id}{success}, "$id success";
		}
	};

=item * body parameters

The operation lists what goes in its body and which of those values it
requires.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %posts ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $posts{$id}{body}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $posts{$id}{required}, "$id required body parameters";
		}
	};

=item * scopes

GitHub names no scope, since the request must not be authenticated.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %posts ) {
		is_deeply $class->endpoints->{$id}{scopes}, $posts{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, a call missing C<credentials> fails
with L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'credentials_revoke' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Credentials';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Credentials>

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
