#!perl

=encoding utf8

=head1 NAME

copilot.t - test Ghojo::Plumbing::Copilot

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Copilot>.
Every operation is a stub, so nothing contacts GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Copilot';

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %mapped = map { $_ => 1 } qw(
	copilot/copilot-content-exclusion-for-organization
	);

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

The table has all 44 operations whose C<operationId> starts with
C<copilot/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 44, 'has 44 operations';
	is scalar( grep { ! m{\Acopilot/} } @operations ), 0, 'every one is a copilot operation';
	};

=item * stubs

Every operation is a stub. It has every key of a full entry and
C<stub>, a C<copilot> doc link pinned to the API version, and it lists
each placeholder in its path as a required path parameter. Only the
content exclusion rules are a C<map>, which adds that key to the entry.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub', ( $mapped{$id} ? 'map' : () ) ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		is !! $endpoint->{map}, !! $mapped{$id}, "$id map";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/copilot/[\w-]+\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * list keys

The two lists that GitHub wraps in an object come in pages and name
the key that holds the list.

=cut

subtest 'list keys' => sub {
	my %list_keys = (
		'copilot/list-copilot-coding-agent-selected-repositories-for-organization' => 'repositories',
		'copilot/list-copilot-seats'                                               => 'seats',
		);

	foreach my $id ( sort keys %list_keys ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, $list_keys{$id}, "$id list_key";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Copilot';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( copilot_list_copilot_seats => org => 'briandfoy' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Copilot>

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
