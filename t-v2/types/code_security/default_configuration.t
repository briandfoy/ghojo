#!perl

=encoding utf8

=head1 NAME

default_configuration.t - test Ghojo::Type::CodeSecurity::DefaultConfiguration

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CodeSecurity::DefaultConfiguration>,
which holds a code security configuration and the new repositories it
applies to by default.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CodeSecurity::DefaultConfiguration';

my %default = (
	default_for_new_repos => 'all',
	configuration         => {
		id                => 1325,
		target_type       => 'organization',
		name              => 'octo-org recommended settings',
		advanced_security => 'enabled',
		secret_scanning   => 'enabled',
		created_at        => '2024-05-01T00:00:00Z',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $default = $class->new( { %default } );
	isa_ok $default, $class;
	is_deeply [ sort keys $default->%* ], [ sort keys %default ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and C<configuration> is
a L<Ghojo::Type::CodeSecurity::Configuration>.

=cut

subtest 'fields' => sub {
	my $default = $class->new( { %default } );
	is $default->default_for_new_repos, 'all', 'default_for_new_repos';

	my $config = $default->configuration;
	isa_ok $config, 'Ghojo::Type::CodeSecurity::Configuration';
	is $config->id, 1325, 'configuration id';
	is $config->name, 'octo-org recommended settings', 'configuration name';
	is $config->secret_scanning, 'enabled', 'configuration secret_scanning';
	isa_ok $config->created_at, 'Ghojo::Type::Value::DateTime';

	my $no_config = $class->new( { default_for_new_repos => 'none' } );
	ok ! defined $no_config->configuration, 'missing configuration stays undefined';
	};

=item * unknown keys

A key that is not a default configuration field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $default = $class->new( { default_for_new_repos => 'all', bogus => 1 } );
	is_deeply [ keys $default->%* ], [ 'default_for_new_repos' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CodeSecurity::DefaultConfiguration>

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
