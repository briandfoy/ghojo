#!perl

=encoding utf8

=head1 NAME

self_hosted_runners_settings.t - test Ghojo::Type::Organization::SelfHostedRunnersSettings

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::SelfHostedRunnersSettings>,
which holds which repositories in an organization may use self-hosted
runners.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::SelfHostedRunnersSettings';

my %settings = (
	enabled_repositories      => 'selected',
	selected_repositories_url => 'https://api.github.com/orgs/octo-org/actions/permissions/self-hosted-runners/repositories',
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

The object keeps every field it is given, and needs only
C<enabled_repositories>.

=cut

subtest 'new' => sub {
	my $settings = $class->new( { %settings } );
	isa_ok $settings, $class;
	is_deeply [ sort keys $settings->%* ], [ qw(enabled_repositories selected_repositories_url) ], 'keeps every field';

	my $all = $class->new( { enabled_repositories => 'all' } );
	isa_ok $all, $class, 'only the required field';
	is_deeply [ keys $all->%* ], [ 'enabled_repositories' ], 'minimal has one field';
	};

=item * required fields

With no argument, or without C<enabled_repositories>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <enabled_repositories>/, 'warning names enabled_repositories';

	@warnings = ();
	my $missing = $class->new( { selected_repositories_url => $settings{selected_repositories_url} } );
	ok ! defined $missing, 'missing enabled_repositories returns nothing';
	is scalar @warnings, 1, 'missing enabled_repositories warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $settings = $class->new( { %settings } );
	is $settings->enabled_repositories, 'selected', 'enabled_repositories';
	is $settings->selected_repositories_url, 'https://api.github.com/orgs/octo-org/actions/permissions/self-hosted-runners/repositories', 'selected_repositories_url';

	my $none = $class->new( { enabled_repositories => 'none' } );
	is $none->enabled_repositories, 'none', 'another enabled_repositories';
	ok ! defined $none->selected_repositories_url, 'missing selected_repositories_url is undef';
	};

=item * unknown keys

A key that is not a self-hosted runners settings field is left out,
with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $settings = $class->new( { enabled_repositories => 'all', bogus => 1 } );
	is_deeply [ keys $settings->%* ], [ 'enabled_repositories' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::SelfHostedRunnersSettings>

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
