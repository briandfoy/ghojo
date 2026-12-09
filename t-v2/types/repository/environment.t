#!perl

=encoding utf8

=head1 NAME

environment.t - test Ghojo::Type::Repository::Environment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Environment>, which holds a
deployment environment in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Environment';

my %environment = (
	id         => 161088068,
	node_id    => 'MDExOkVudmlyb25tZW50MTYxMDg4MDY4',
	name       => 'staging',
	url        => 'https://api.github.com/repos/github/hello-world/environments/staging',
	html_url   => 'https://github.com/github/hello-world/deployments/activity_log?environments_filter=staging',
	created_at => '2020-11-23T22:00:40Z',
	updated_at => '2020-11-23T22:00:40Z',
	protection_rules => [
		{ id => 3736, node_id => 'MDQ6R2F0ZTM3MzY=', type => 'wait_timer', wait_timer => 30 },
		{ id => 3756, node_id => 'MDQ6R2F0ZTM3NTY=', type => 'branch_policy' },
		],
	deployment_branch_policy => {
		protected_branches     => false,
		custom_branch_policies => true,
		},
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every environment field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $environment = $class->new( { %environment } );
	isa_ok( $environment, $class );
	is_deeply( [ sort keys $environment->%* ], [ sort keys %environment ], 'keeps every field' );

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $environment = $class->new( { %environment } );
	my %datetime = map { $_ => 1 } $class->_datetime_fields;
	foreach my $field ( sort keys %environment ) {
		if( $datetime{$field} and defined $environment{$field} ) {
			is( $environment->$field()->moment, Time::Moment->from_string( $environment{$field} ), "$field" );
			next;
			}
		is_deeply( $environment->$field(), $environment{$field}, "$field" );
		}
	};

=item * unknown keys

A key that is not an environment field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $environment = $class->new( { name => 'release', bogus => 1 } );
	is_deeply( [ keys $environment->%* ], [ 'name' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

=item * timestamps

The timestamp fields are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'timestamps' => sub {
	my $environment = $class->new( { %environment } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok( $environment->$field(), 'Ghojo::Type::Value::DateTime', $field );
		}
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Environment>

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
