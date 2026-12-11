#!perl

=encoding utf8

=head1 NAME

preference.t - test Ghojo::Type::Repository::CheckSuite::Preference

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CheckSuite::Preference>,
which holds a repository's preferences for check suites.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CheckSuite::Preference';

my %preference = (
	preferences => {
		auto_trigger_checks => [
			{ app_id => 2, setting => true  },
			{ app_id => 4, setting => false },
			],
		},
	repository => {
		id        => 1296269,
		node_id   => 'MDEwOlJlcG9zaXRvcnkxMjk2MjY5',
		name      => 'Hello-World',
		full_name => 'octocat/Hello-World',
		owner     => { login => 'octocat', id => 1 },
		private   => false,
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $preference = $class->new( { %preference } );
	isa_ok $preference, $class;
	is_deeply [ sort keys $preference->%* ], [ qw(preferences repository) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<preferences> or C<repository>, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <preferences>/, 'warning names preferences';

	foreach my $field ( qw(preferences repository) ) {
		@warnings = ();
		my %hash = %preference;
		delete $hash{$field};
		my $missing = $class->new( \%hash );
		ok ! defined $missing, "missing $field returns nothing";
		is scalar @warnings, 1, "missing $field warns once";
		like $warnings[0], qr/missing required key <$field>/, "warning names $field";
		like $warnings[0], qr/\QGhojo::Type::Repository::CheckSuite::Preference\E/, 'warning names the class';
		}
	};

=item * fields

Each field is a method that returns its value, and C<repository> is a
L<Ghojo::Type::Repository>.

=cut

subtest 'fields' => sub {
	my $preference = $class->new( { %preference } );

	my $checks = $preference->preferences->{auto_trigger_checks};
	is scalar $checks->@*, 2, 'two auto_trigger_checks';
	is $checks->[0]{app_id}, 2, 'first app_id';
	ok $checks->[0]{setting}, 'first setting is true';
	is $checks->[1]{app_id}, 4, 'second app_id';
	ok ! $checks->[1]{setting}, 'second setting is false';

	isa_ok $preference->repository, 'Ghojo::Type::Repository', 'repository';
	is $preference->repository->id, 1296269, 'repository id';
	is $preference->repository->full_name, 'octocat/Hello-World', 'repository full_name';
	isa_ok $preference->repository->owner, 'Ghojo::Type::User', 'repository owner';

	my $no_checks = $class->new( { %preference, preferences => {} } );
	isa_ok $no_checks, $class, 'empty preferences';
	is_deeply $no_checks->preferences, {}, 'preferences can be empty';
	};

=item * unknown keys

A key that is not a check suite preference field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $preference = $class->new( { %preference, bogus => 1 } );
	is_deeply [ sort keys $preference->%* ], [ qw(preferences repository) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CheckSuite::Preference>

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
