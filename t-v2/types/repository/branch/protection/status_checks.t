#!perl

=encoding utf8

=head1 NAME

status_checks.t - test Ghojo::Type::Repository::Branch::Protection::StatusChecks

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>, which
holds the status checks a protected branch requires.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch::Protection::StatusChecks';

my %required = (
	url          => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks',
	contexts_url => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks/contexts',
	strict       => true,
	contexts     => [ 'continuous-integration/travis-ci' ],
	checks       => [
		{ context => 'continuous-integration/travis-ci', app_id => undef },
		{ context => 'build', app_id => 15368 },
		],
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
	my $checks = $class->new( { %required } );
	isa_ok $checks, $class;
	is_deeply [ sort keys $checks->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $checks = $class->new( { %required } );
	is $checks->url, 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks', 'url';
	is $checks->contexts_url, 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_status_checks/contexts', 'contexts_url';
	ok $checks->strict, 'strict';
	is_deeply $checks->contexts, [ 'continuous-integration/travis-ci' ], 'contexts';

	is scalar $checks->checks->@*, 2, 'two checks';
	is $checks->checks->[0]{context}, 'continuous-integration/travis-ci', 'first check context';
	ok ! defined $checks->checks->[0]{app_id}, 'first check has no app_id';
	is $checks->checks->[1]{context}, 'build', 'second check context';
	is $checks->checks->[1]{app_id}, 15368, 'second check app_id';

	my $loose = $class->new( { %required, strict => false, contexts => [], checks => [] } );
	ok ! $loose->strict, 'strict is false';
	is_deeply $loose->contexts, [], 'empty contexts';
	is_deeply $loose->checks, [], 'empty checks';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $checks = $class->new( \%hash );
		ok ! defined $checks, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a status check policy field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $checks = $class->new( { %required, enforcement_level => 'everyone' } );
	is_deeply [ sort keys $checks->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <enforcement_level>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch::Protection::StatusChecks>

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
