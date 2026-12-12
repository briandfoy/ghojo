#!perl

=encoding utf8

=head1 NAME

version.t - test Ghojo::Type::Ruleset::Version

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Ruleset::Version>, which holds one
version in a ruleset's history.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Ruleset::Version';

my %history = (
	version_id => 3,
	actor      => { id => 1, type => 'User' },
	updated_at => '2026-12-01T12:00:00Z',
	);

my %with_state = (
	%history,
	state => {
		id          => 42,
		name        => 'Main branch',
		target      => 'branch',
		enforcement => 'active',
		},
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

The object keeps every field it is given, as a version in a history
and as one version with its state.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ history => \%history ], [ with_state => \%with_state ] ) {
		my( $name, $hash ) = $shape->@*;
		my $version = $class->new( { $hash->%* } );
		isa_ok $version, $class, $name;
		is_deeply [ sort keys $version->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<updated_at> is a
L<Ghojo::Type::Value::DateTime>, and a version in a history has no
state.

=cut

subtest 'fields' => sub {
	my $version = $class->new( { %with_state } );
	is $version->version_id, 3, 'version_id';
	is $version->actor->{id}, 1, 'actor id';
	is $version->actor->{type}, 'User', 'actor type';
	is $version->state->{name}, 'Main branch', 'state name';
	is $version->state->{enforcement}, 'active', 'state enforcement';

	isa_ok $version->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $version->updated_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'updated_at time';

	my $history = $class->new( { %history } );
	ok ! defined $history->state, 'history has no state';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing. C<state> is not required.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $version = $class->new;
	ok ! defined $version, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(version_id actor updated_at) ) {
		my %missing = %with_state;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $version = $class->new( { %missing } );
		ok ! defined $version, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a ruleset version field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $version = $class->new( { %history, bogus => 1 } );
	is_deeply [ sort keys $version->%* ], [ sort keys %history ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Ruleset::Version>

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
