#!perl

=encoding utf8

=head1 NAME

rate_limit_resource.t - test Ghojo::Type::RateLimitResource

=head1 DESCRIPTION

These tests check L<Ghojo::Type::RateLimitResource>, which holds one
named rate-limit budget.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::RateLimitResource';

my %core = (
	name      => 'core',
	limit     => 5000,
	used      => 1,
	remaining => 4999,
	reset     => 1691591363,
	);

my @names = qw(
	actions_runner_registration
	code_scanning_autofix
	code_search
	copilot_usage_records
	core
	dependency_sbom
	dependency_snapshots
	graphql
	integration_manifest
	scim
	search
	source_import
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new> and an C<is_> method for each budget name.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, 'new', map { "is_$_" } @names );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * fields

A budget keeps every field it is given, and each field is a method
that returns its value.

=cut

subtest 'fields' => sub {
	my $resource = $class->new( { %core } );
	isa_ok( $resource, $class );
	is_deeply( [ sort keys $resource->%* ], [ sort keys %core ], 'keeps every field' );
	foreach my $field ( sort keys %core ) {
		is( $resource->$field(), $core{$field}, "$field" );
		}

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * is_ methods

For each budget name, only the C<is_> method for that name returns
true.

=cut

subtest 'is_ methods' => sub {
	foreach my $name ( @names ) {
		my $resource = $class->new( { %core, name => $name } );
		foreach my $other ( @names ) {
			my $method = "is_$other";
			if( $name eq $other ) {
				ok( $resource->$method(), "$name is $other" );
				}
			else {
				ok( ! $resource->$method(), "$name is not $other" );
				}
			}
		}
	};

=item * no name

A budget without a name, or with a name that is not a budget, is none
of the budgets.

=cut

subtest 'no name' => sub {
	my %no_name = %core;
	delete $no_name{name};

	my %cases = (
		'no name'      => { %no_name },
		'undef name'   => { %no_name, name => undef },
		'unknown name' => { %no_name, name => 'not_a_budget' },
		);

	foreach my $label ( sort keys %cases ) {
		my $resource = $class->new( $cases{$label} );
		foreach my $name ( @names ) {
			my $method = "is_$name";
			ok( ! $resource->$method(), "$label is not $name" );
			}
		}
	};

=item * unknown keys

A key that is not a budget field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $resource = $class->new( { %core, bogus => 1 } );
	is_deeply( [ sort keys $resource->%* ], [ sort keys %core ], 'leaves out the unknown key' );

	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::RateLimitResource>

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
