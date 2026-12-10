#!perl

=encoding utf8

=head1 NAME

campaign.t - test Ghojo::Type::Organization::Campaign

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Campaign>, which holds a
security campaign in an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Campaign';

my %required = (
	number       => 3,
	created_at   => '2024-02-14T12:29:18Z',
	updated_at   => '2024-02-15T08:00:00Z',
	description  => 'Address critical alerts before they are exploited.',
	managers     => [ { login => 'octocat', id => 1 } ],
	ends_at      => '2024-03-14T12:29:18Z',
	state        => 'open',
	contact_link => undef,
	);

my %full = (
	%required,
	name          => 'Critical CodeQL alert',
	team_managers => [ { id => 7, slug => 'security' } ],
	published_at  => '2024-02-14T13:00:00Z',
	closed_at     => '2024-03-20T09:30:00Z',
	contact_link  => 'https://example.com/help',
	alert_stats   => { open_count => 10, closed_count => 3, in_progress_count => 2 },
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $campaign = $class->new( { $hash->%* } );
		isa_ok $campaign, $class, $name;
		is_deeply [ sort keys $campaign->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * required fields

C<new> warns and returns nothing when it gets no argument or when a
required field is missing. A required field that is C<undef> is fine.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	ok ! defined $class->new, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';

	@warnings = ();
	my %missing = %required;
	delete $missing{state};
	ok ! defined $class->new( \%missing ), 'missing state returns nothing';
	is scalar @warnings, 1, 'missing state warns once';
	like $warnings[0], qr/missing required key <state>/, 'warning names the key';

	@warnings = ();
	my %no_link = %required;
	delete $no_link{contact_link};
	ok ! defined $class->new( \%no_link ), 'missing contact_link returns nothing';
	like $warnings[0], qr/missing required key <contact_link>/, 'warning names contact_link';

	@warnings = ();
	isa_ok $class->new( { %required } ), $class, 'undef contact_link';
	is scalar @warnings, 0, 'undef contact_link does not warn';
	};

=item * fields

Each field is a method that returns its value. The timestamps are
L<Ghojo::Type::Value::DateTime> objects, the managers are
L<Ghojo::Type::User> objects, and the team managers are
L<Ghojo::Type::Organization::Team> objects.

=cut

subtest 'fields' => sub {
	my $campaign = $class->new( { %full } );
	is $campaign->number, 3, 'number';
	is $campaign->name, 'Critical CodeQL alert', 'name';
	is $campaign->description, 'Address critical alerts before they are exploited.', 'description';
	is $campaign->state, 'open', 'state';
	is $campaign->contact_link, 'https://example.com/help', 'contact_link';
	is_deeply $campaign->alert_stats, { open_count => 10, closed_count => 3, in_progress_count => 2 }, 'alert_stats';

	my %times = (
		created_at   => '2024-02-14T12:29:18Z',
		updated_at   => '2024-02-15T08:00:00Z',
		published_at => '2024-02-14T13:00:00Z',
		ends_at      => '2024-03-14T12:29:18Z',
		closed_at    => '2024-03-20T09:30:00Z',
		);
	foreach my $field ( sort keys %times ) {
		isa_ok $campaign->$field, 'Ghojo::Type::Value::DateTime', $field;
		is $campaign->$field->as_utc_string, $times{$field}, "$field value";
		}

	is scalar $campaign->managers->@*, 1, 'one manager';
	isa_ok $campaign->managers->[0], 'Ghojo::Type::User', 'manager';
	is $campaign->managers->[0]->login, 'octocat', 'manager login';

	is scalar $campaign->team_managers->@*, 1, 'one team manager';
	isa_ok $campaign->team_managers->[0], 'Ghojo::Type::Organization::Team', 'team manager';
	is $campaign->team_managers->[0]->slug, 'security', 'team manager slug';

	my $open = $class->new( { %required } );
	ok ! defined $open->closed_at, 'open campaign has no closed_at';
	ok ! defined $open->contact_link, 'undefined contact_link stays undefined';
	ok ! defined $open->team_managers, 'no team_managers';
	};

=item * unknown keys

A key that is not a campaign field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $campaign = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $campaign->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Campaign>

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
