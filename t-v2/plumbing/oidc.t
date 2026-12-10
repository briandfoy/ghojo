#!perl

=encoding utf8

=head1 NAME

oidc.t - test Ghojo::Plumbing::Oidc

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Oidc>, then
send each implemented operation to an enterprise or organization that
doesn't exist.

The tests that contact GitHub change nothing. They use the token from
L<Local::TestUtils/api_token>, and fail if there is no token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Oidc';

my $missing_enterprise = 'ghojo-no-such-enterprise';
my $missing_org        = 'ghojo-no-such-org';

my %implemented = (
	'oidc/create-oidc-custom-property-inclusion-for-enterprise' => 'POST /enterprises/{enterprise}/actions/oidc/customization/properties/repo',
	'oidc/create-oidc-custom-property-inclusion-for-org'        => 'POST /orgs/{org}/actions/oidc/customization/properties/repo',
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

The table has all 8 operations whose C<operationId> starts with
C<oidc/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 8, 'has 8 operations';
	is scalar( grep { ! m{\Aoidc/} } @operations ), 0, 'every one is an oidc operation';
	};

=item * implemented

Each of the 2 implemented operations has its method and path, every
key of a full entry, and an C<actions/oidc> doc link pinned to the API
version. It returns a L<Ghojo::Type::Oidc::CustomPropertyInclusion>,
doesn't come in pages, and lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::Oidc::CustomPropertyInclusion', "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/actions/oidc\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Each implemented operation succeeds with a 201 and a JSON body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{success}, [ 201 ], "$id success statuses";
		is_deeply $class->endpoints->{$id}{media_types}{201}, [ 'application/json' ], "$id 201 media type";
		}
	};

=item * body parameters

Each implemented operation requires C<custom_property_name> in the
body.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %implemented ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], [ qw(custom_property_name) ], "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [ qw(custom_property_name) ], "$id required body parameters";
		}
	};

=item * scopes

The enterprise operation needs C<admin:enterprise>, and the
organization one needs C<admin:org>.

=cut

subtest 'scopes' => sub {
	my %scopes = (
		'oidc/create-oidc-custom-property-inclusion-for-enterprise' => [ 'admin:enterprise' ],
		'oidc/create-oidc-custom-property-inclusion-for-org'        => [ 'admin:org' ],
		);

	foreach my $id ( sort keys %scopes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $scopes{$id}, "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, an C<actions/oidc> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 6, 'has 6 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/actions/oidc\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Oidc';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( oidc_get_oidc_custom_sub_template_for_org => org => 'github' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating an inclusion without C<custom_property_name> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( oidc_create_oidc_custom_property_inclusion_for_enterprise => enterprise => $missing_enterprise )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( oidc_create_oidc_custom_property_inclusion_for_org => org => $missing_org )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating an inclusion for an enterprise or an
organization that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'oidc_create_oidc_custom_property_inclusion_for_enterprise' )
		->call_ok( oidc_create_oidc_custom_property_inclusion_for_enterprise => enterprise => $missing_enterprise, custom_property_name => 'environment' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'oidc_create_oidc_custom_property_inclusion_for_org' )
		->call_ok( oidc_create_oidc_custom_property_inclusion_for_org => org => $missing_org, custom_property_name => 'environment' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Oidc>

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
