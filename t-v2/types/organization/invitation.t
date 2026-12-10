#!perl

=encoding utf8

=head1 NAME

invitation.t - test Ghojo::Type::Organization::Invitation

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Invitation>, which holds
an invitation to join an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Invitation';

my %invitation = (
	id                   => 1,
	login                => 'monalisa',
	node_id              => 'MDIyOk9yZ2FuaXphdGlvbkludml0YXRpb24x',
	email                => 'octocat@github.com',
	role                 => 'direct_member',
	failed_reason        => undef,
	team_count           => 2,
	invitation_teams_url => 'https://api.github.com/organizations/2/invitations/1/teams',
	invitation_source    => 'member',
	);

my %timestamps = (
	created_at => '2016-11-30T06:46:10Z',
	failed_at  => undef,
	);

my %inviter = (
	login => 'other_user',
	id    => 1,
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

The object keeps every invitation field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %invitation, %timestamps, inviter => { %inviter } );
	my $invitation = $class->new( { %hash } );
	isa_ok $invitation, $class;
	is_deeply [ sort keys $invitation->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $invitation = $class->new( { %invitation } );
	foreach my $field ( sort keys %invitation ) {
		is $invitation->$field(), $invitation{$field}, "$field";
		}
	};

=item * timestamps

C<created_at> and C<failed_at> are L<Ghojo::Type::Value::DateTime>
objects, and an undefined one stays undefined.

=cut

subtest 'timestamps' => sub {
	my $failed = $class->new( { %invitation, %timestamps, failed_at => '2016-12-07T06:46:10Z' } );
	foreach my $field ( qw(created_at failed_at) ) {
		isa_ok $failed->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $failed->failed_at->as_utc_string, '2016-12-07T06:46:10Z', 'failed_at keeps the time';

	my $pending = $class->new( { %invitation, %timestamps } );
	is $pending->created_at->as_utc_string, '2016-11-30T06:46:10Z', 'created_at keeps the time';
	ok ! defined $pending->failed_at, 'undefined failed_at stays undefined';
	};

=item * inviter

C<inviter> is a L<Ghojo::Type::User>.

=cut

subtest 'inviter' => sub {
	my $invitation = $class->new( { %invitation, inviter => { %inviter } } );
	isa_ok $invitation->inviter, 'Ghojo::Type::User', 'inviter';
	is $invitation->inviter->login, 'other_user', 'inviter login';
	};

=item * unknown keys

A key that is not an invitation field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $invitation = $class->new( { id => 1, bogus => 1 } );
	is_deeply [ keys $invitation->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Invitation>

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
