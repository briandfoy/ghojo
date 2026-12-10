#!perl

=encoding utf8

=head1 NAME

role.t - test Ghojo::Type::Organization::Role

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Role>, which holds a role
in an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Role';

my %role = (
	id          => 8030,
	name        => 'Security Engineer',
	description => 'Able to read and write code scanning alerts',
	base_role   => 'maintain',
	source      => 'Organization',
	permissions => [ 'delete_alerts_code_scanning', 'edit_alerts_code_scanning' ],
	);

my %timestamps = (
	created_at => '2022-07-04T22:19:11Z',
	updated_at => '2022-07-04T22:20:11Z',
	);

my %organization = (
	login => 'github',
	id    => 9919,
	type  => 'Organization',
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

The object keeps every role field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %role, %timestamps, organization => { %organization } );
	my $role = $class->new( { %hash } );
	isa_ok $role, $class;
	is_deeply [ sort keys $role->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $role = $class->new( { %role } );
	foreach my $field ( sort keys %role ) {
		is_deeply $role->$field(), $role{$field}, "$field";
		}
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $role = $class->new( { %role, %timestamps } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $role->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $role->updated_at->as_utc_string, '2022-07-04T22:20:11Z', 'updated_at keeps the time';
	};

=item * organization

C<organization> is a L<Ghojo::Type::User>, and an undefined one stays
undefined.

=cut

subtest 'organization' => sub {
	my $role = $class->new( { %role, organization => { %organization } } );
	isa_ok $role->organization, 'Ghojo::Type::User', 'organization';
	is $role->organization->login, 'github', 'organization login';

	my $predefined = $class->new( { %role, organization => undef } );
	ok ! defined $predefined->organization, 'undefined organization stays undefined';
	};

=item * unknown keys

A key that is not a role field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $role = $class->new( { name => 'all_repo_read', bogus => 1 } );
	is_deeply [ keys $role->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Role>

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
