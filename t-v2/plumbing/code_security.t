#!perl

=encoding utf8

=head1 NAME

code_security.t - test Ghojo::Plumbing::CodeSecurity

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CodeSecurity>. Every operation is a stub, so
nothing contacts GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CodeSecurity';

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

The table has all 20 operations whose C<operationId> starts with
C<code-security/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 20, 'has 20 operations';
	is scalar( grep { ! m{\Acode-security/} } @operations ), 0, 'every one is a code-security operation';
	};

=item * stubs

Every operation is a stub. It has every key of a full entry and
C<stub>, a C<code-security> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-security/configurations\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * cursor pages

The four lists come in pages as bare arrays, and page with the
C<before> and C<after> cursors rather than C<page>.

=cut

subtest 'cursor pages' => sub {
	my @ids = qw(
		code-security/get-configurations-for-enterprise
		code-security/get-configurations-for-org
		code-security/get-repositories-for-configuration
		code-security/get-repositories-for-enterprise-configuration
		);

	foreach my $id ( @ids ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id pages";
		is $endpoint->{list_key}, undef, "$id has no list_key";

		my %query = map { $_->{name} => 1 } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@*;
		ok $query{$_}, "$id takes $_" for qw(per_page before after);
		ok ! $query{page}, "$id does not take page";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::CodeSecurity';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( code_security_get_configuration => org => 'octo-org', configuration_id => 1325 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CodeSecurity>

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
