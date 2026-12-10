#!perl

=encoding utf8

=head1 NAME

codes_of_conduct.t - test Ghojo::Plumbing::CodesOfConduct

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CodesOfConduct>, then fetch codes of conduct from
GitHub.

The tests that fetch contact GitHub without a token. They get the
Contributor Covenant and the list of all codes of conduct.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CodesOfConduct';

our $TODO;

my %implemented = (
	'codes-of-conduct/get-all-codes-of-conduct' => 'GET /codes_of_conduct',
	'codes-of-conduct/get-conduct-code'         => 'GET /codes_of_conduct/{key}',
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

The table has both operations whose C<operationId> starts with
C<codes-of-conduct/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 2, 'has 2 operations';
	is scalar( grep { ! m{\Acodes-of-conduct/} } @operations ), 0, 'every one is a codes-of-conduct operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry, and a
C<codes-of-conduct> doc link pinned to the API version. It returns a
L<Ghojo::Type::CodeOfConduct>, succeeds with a 200, needs no scopes,
doesn't come in pages, and lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::CodeOfConduct', "$id returns a code of conduct";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		ok ! $endpoint->{pages}, "$id has no pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/codes-of-conduct/codes-of-conduct\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::CodesOfConduct';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get a code of conduct

Without a token, Ghojo gets the Contributor Covenant, and can't find a
code of conduct that doesn't exist.

=cut

subtest 'get a code of conduct' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'codes_of_conduct_get_conduct_code' )
		->call_ok( codes_of_conduct_get_conduct_code => key => 'contributor_covenant' )
		->success_isa_ok( 'Ghojo::Type::CodeOfConduct' )
		->interstitial( sub ( $ghojo, $result ) {
			my $code = $result->objects->first;
			$code->key eq 'contributor_covenant' and length $code->body;
			}, 'got the Contributor Covenant' )

		->call_ok( codes_of_conduct_get_conduct_code => key => 'ghojo-no-such-code' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

=item * get all codes of conduct

Without a token, Ghojo gets the list of all codes of conduct. This is a
TODO test: the engine doesn't handle a list response yet.

=cut

subtest 'get all codes of conduct' => sub {
	TODO: {
		local $TODO = 'the engine does not handle a list response yet';

		Local::Test::Ghojo->new
			->ghojo_ok

			->can_call_ok( 'codes_of_conduct_get_all_codes_of_conduct' )
			->call_ok( 'codes_of_conduct_get_all_codes_of_conduct' )
			->success_isa_ok( 'Ghojo::Type::CodeOfConduct' );
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CodesOfConduct>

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
