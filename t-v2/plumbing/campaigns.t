#!perl

=encoding utf8

=head1 NAME

campaigns.t - test Ghojo::Plumbing::Campaigns

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Campaigns>, then send the implemented operations to
an organization that doesn't exist.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Campaigns';

my $missing_org = 'ghojo-no-such-org';

my %implemented = (
	'campaigns/create-campaign' => [ 'POST /orgs/{org}/campaigns', 'Ghojo::Type::Organization::Campaign' ],
	'campaigns/delete-campaign' => [ 'DELETE /orgs/{org}/campaigns/{campaign_number}', undef ],
	'campaigns/update-campaign' => [ 'PATCH /orgs/{org}/campaigns/{campaign_number}', 'Ghojo::Type::Organization::Campaign' ],
	);

my %campaign = (
	org         => $missing_org,
	name        => 'Ghojo test',
	description => 'A campaign that Ghojo never creates',
	ends_at     => '2099-01-01T00:00:00Z',
	);

my $alerts = [ { repository_id => 1, alert_numbers => [ 1 ] } ];

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %one_of = (
	'campaigns/create-campaign' => [ [ 'code_scanning_alerts' ], [ 'secret_scanning_alerts' ] ],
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

The table has all 5 operations whose C<operationId> starts with
C<campaigns/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 5, 'has 5 operations';
	is scalar( grep { ! m{\Acampaigns/} } @operations ), 0, 'every one is a campaigns operation';
	};

=item * implemented

Each implemented operation has its method and path, every key of a
full entry (and C<one_of> for creating a campaign), what it returns,
and a C<campaigns> doc link pinned to the API version. It doesn't come
in pages, and it lists each placeholder in its path as a required path
parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $one_of{$id} ? 'one_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{one_of}, $one_of{$id}, "$id one_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/campaigns/campaigns\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Creating a campaign succeeds with a 200, updating one with a 200 and
a JSON body, and deleting one with a 204 and no body.

=cut

subtest 'success' => sub {
	is_deeply $class->endpoints->{'campaigns/create-campaign'}{success}, [ 200 ], 'campaigns/create-campaign success statuses';
	is_deeply $class->endpoints->{'campaigns/delete-campaign'}{success}, [ 204 ], 'campaigns/delete-campaign success statuses';
	is_deeply $class->endpoints->{'campaigns/delete-campaign'}{media_types}, { 204 => [] }, 'campaigns/delete-campaign media types';
	is_deeply $class->endpoints->{'campaigns/update-campaign'}{success}, [ 200 ], 'campaigns/update-campaign success statuses';
	is_deeply $class->endpoints->{'campaigns/update-campaign'}{media_types}, { 200 => [ 'application/json' ] }, 'campaigns/update-campaign media types';
	};

=item * body parameters

Creating a campaign requires C<name>, C<description> and C<ends_at> in
the body, and can send the managers, a contact link, the alerts, and
C<generate_issues>. Every value in its C<one_of> is a body parameter.
Updating a campaign can send its details and its C<state>, and
requires none of them. Deleting a campaign sends no body.

=cut

subtest 'body parameters' => sub {
	my $endpoint = $class->endpoints->{'campaigns/create-campaign'};
	my @body     = grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
	my %body     = map { $_->{name} => true } @body;

	is_deeply
		[ map { $_->{name} } @body ],
		[ qw(name description managers team_managers ends_at contact_link code_scanning_alerts generate_issues secret_scanning_alerts) ],
		'campaigns/create-campaign body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [ qw(name description ends_at) ], 'campaigns/create-campaign required body parameters';
	is scalar( grep { ! $body{$_} } map { $_->@* } $endpoint->{one_of}->@* ), 0, 'campaigns/create-campaign one_of names only body parameters';

	is_deeply
		[ map { $_->{name} } grep { $_->{in} eq 'body' } $class->endpoints->{'campaigns/delete-campaign'}{parameters}->@* ],
		[],
		'campaigns/delete-campaign body parameters';

	my @update = grep { $_->{in} eq 'body' } $class->endpoints->{'campaigns/update-campaign'}{parameters}->@*;
	is_deeply
		[ map { $_->{name} } @update ],
		[ qw(name description managers team_managers ends_at contact_link state) ],
		'campaigns/update-campaign body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @update ], [], 'campaigns/update-campaign required body parameters';
	};

=item * scopes

Creating, updating and deleting a campaign need the
C<security_events> scope.

=cut

subtest 'scopes' => sub {
	is_deeply $class->endpoints->{'campaigns/create-campaign'}{scopes}, [ 'security_events' ], 'campaigns/create-campaign scopes';
	is_deeply $class->endpoints->{'campaigns/delete-campaign'}{scopes}, [ 'security_events' ], 'campaigns/delete-campaign scopes';
	is_deeply $class->endpoints->{'campaigns/update-campaign'}{scopes}, [ 'security_events' ], 'campaigns/update-campaign scopes';
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<campaigns> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter. None
has C<one_of>.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 2, 'has 2 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/campaigns/campaigns\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::Campaigns';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( campaigns_list_org_campaigns => org => 'github' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * missing values

Creating a campaign without C<ends_at>, with neither
C<code_scanning_alerts> nor C<secret_scanning_alerts>, or with both,
returns a L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	my %no_end = %campaign;
	delete $no_end{ends_at};

	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( campaigns_create_campaign => %no_end, code_scanning_alerts => $alerts )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( campaigns_create_campaign => %campaign )
		->error_isa_ok( 'Ghojo::Error::Validation' )

		->call_ok( campaigns_create_campaign => %campaign, code_scanning_alerts => $alerts, secret_scanning_alerts => $alerts )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, creating, updating or deleting a campaign for an
organization that doesn't exist gets a 404, and changes nothing.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok
		->can_call_ok( 'campaigns_create_campaign' )
		->call_ok( campaigns_create_campaign => %campaign, code_scanning_alerts => $alerts )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'campaigns_delete_campaign' )
		->call_ok( campaigns_delete_campaign => org => $missing_org, campaign_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->can_call_ok( 'campaigns_update_campaign' )
		->call_ok( campaigns_update_campaign => org => $missing_org, campaign_number => 1, name => 'Ghojo test' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Campaigns>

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
