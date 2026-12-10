#!perl

=encoding utf8

=head1 NAME

emojis.t - test Ghojo::Plumbing::Emojis

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Emojis>,
then fetch the emojis from GitHub.

The test that fetches contacts GitHub without a token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Emojis';

my %implemented = (
	'emojis/get' => 'GET /emojis',
	);

my @entry_keys = qw(docs list_key map media_types method pages parameters path returns scopes success summary);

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
C<emojis/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 1, 'has 1 operation';
	is scalar( grep { ! m{\Aemojis/} } @operations ), 0, 'every one is an emojis operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry, and
an C<emojis> doc link pinned to the API version. Its response is a map
of L<Ghojo::Type::Emoji>. It succeeds with a 200, needs no scopes,
doesn't come in pages, and lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::Emoji', "$id returns emojis";
		ok $endpoint->{map}, "$id is a map";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		ok ! $endpoint->{pages}, "$id has no pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/emojis/emojis\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::Emojis';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get emojis

Without a token, Ghojo gets the emojis, including C<+1> with the URL
of its image and its character.

=cut

subtest 'get emojis' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'emojis_get' )
		->call_ok( 'emojis_get' )
		->success_isa_ok( 'Ghojo::Type::Emoji' )
		->interstitial( sub ( $ghojo, $result ) {
			my $emoji = $result->objects->first( sub { $_->name eq '+1' } ) // return false;
			$emoji->url =~ m{\Ahttps://\S+/1f44d\.png}a and $emoji->character eq "\x{1f44d}";
			}, 'got the +1 emoji' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Emojis>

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
