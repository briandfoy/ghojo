#!perl

=encoding utf8

=head1 NAME

membership.t - test Ghojo::Type::Organization::Membership

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Membership>, which holds
a user's membership in an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Membership';

my %membership = (
	url                                            => 'https://api.github.com/orgs/octocat/memberships/defunkt',
	state                                          => 'active',
	role                                           => 'admin',
	direct_membership                              => true,
	enterprise_teams_providing_indirect_membership => [ 'ent:team-one', 'ent:team-two' ],
	organization_url                               => 'https://api.github.com/orgs/octocat',
	permissions                                    => { can_create_repository => true },
	);

my %organization = (
	login => 'octocat',
	id    => 1,
	url   => 'https://api.github.com/orgs/octocat',
	);

my %user = (
	login => 'defunkt',
	id    => 2,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every membership field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %membership, organization => { %organization }, user => { %user } );
	my $membership = $class->new( { %hash } );
	isa_ok $membership, $class;
	is_deeply [ sort keys $membership->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $membership = $class->new( { %membership } );
	foreach my $field ( sort keys %membership ) {
		is_deeply $membership->$field(), $membership{$field}, "$field";
		}
	};

=item * organization and user

C<organization> is a L<Ghojo::Type::Organization> and C<user> is a
L<Ghojo::Type::User>, and an undefined one stays undefined.

=cut

subtest 'organization and user' => sub {
	my $membership = $class->new( { %membership, organization => { %organization }, user => { %user } } );
	isa_ok $membership->organization, 'Ghojo::Type::Organization', 'organization';
	is $membership->organization->login, 'octocat', 'organization login';
	isa_ok $membership->user, 'Ghojo::Type::User', 'user';
	is $membership->user->login, 'defunkt', 'user login';

	my $nobody = $class->new( { %membership, organization => undef, user => undef } );
	ok ! defined $nobody->organization, 'undefined organization stays undefined';
	ok ! defined $nobody->user, 'undefined user stays undefined';
	};

=item * unknown keys

A key that is not a membership field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $membership = $class->new( { role => 'member', bogus => 1 } );
	is_deeply [ keys $membership->%* ], [ 'role' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Membership>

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
