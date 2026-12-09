#!perl

=encoding utf8

=head1 NAME

workflow.t - test Ghojo::Type::Repository::Workflow

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow>, which holds a
GitHub Actions workflow in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Workflow';

my %workflow = (
	id         => 161335,
	node_id    => 'MDg6V29ya2Zsb3cxNjEzMzU=',
	name       => 'CI',
	path       => '.github/workflows/blank.yaml',
	state      => 'active',
	created_at => '2020-01-08T23:48:37.000-08:00',
	updated_at => '2020-01-08T23:50:21.000-08:00',
	deleted_at => undef,
	url        => 'https://api.github.com/repos/octo-org/octo-repo/actions/workflows/161335',
	html_url   => 'https://github.com/octo-org/octo-repo/blob/master/.github/workflows/161335',
	badge_url  => 'https://github.com/octo-org/octo-repo/workflows/CI/badge.svg',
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

The object keeps every workflow field it is given, without warnings, and
has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $workflow = $class->new( { %workflow } );
	isa_ok( $workflow, $class );
	is_deeply( [ sort keys $workflow->%* ], [ sort keys %workflow ], 'keeps every field' );
	is( scalar @warnings, 0, 'does not warn' );

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $workflow = $class->new( { %workflow } );
	my %datetime = map { $_ => 1 } $class->_datetime_fields;
	foreach my $field ( sort keys %workflow ) {
		if( $datetime{$field} and defined $workflow{$field} ) {
			is( $workflow->$field()->moment, Time::Moment->from_string( $workflow{$field} ), "$field" );
			next;
			}
		is( $workflow->$field(), $workflow{$field}, "$field" );
		}
	};

=item * unknown keys

A key that is not a workflow field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $workflow = $class->new( { name => 'CI', bogus => 1 } );
	is_deeply( [ keys $workflow->%* ], [ 'name' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

=item * timestamps

The timestamp fields are L<Ghojo::Type::Value::DateTime> objects, an
undefined one stays undefined, and a value that is not a timestamp is
kept with a warning.

=cut

subtest 'timestamps' => sub {
	my $workflow = $class->new( { %workflow } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok( $workflow->$field(), 'Ghojo::Type::Value::DateTime', $field );
		}
	ok( ! defined $workflow->deleted_at, 'undefined deleted_at stays undefined' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $bad = $class->new( { created_at => 'yesterday' } );
	is( $bad->created_at, 'yesterday', 'keeps a value that is not a timestamp' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/Could not parse <yesterday>/, 'warning names the value' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow>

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
