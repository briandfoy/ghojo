#!perl

=encoding utf8

=head1 NAME

actions_permissions.t - test Ghojo::Type::Organization::ActionsPermissions

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::ActionsPermissions>,
which holds the GitHub Actions permissions of an organization.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::ActionsPermissions';

my %permissions = (
	enabled_repositories      => 'selected',
	selected_repositories_url => 'https://api.github.com/orgs/octo-org/actions/permissions/repositories',
	allowed_actions           => 'selected',
	selected_actions_url      => 'https://api.github.com/orgs/octo-org/actions/permissions/selected-actions',
	sha_pinning_required      => true,
	);

my @fields = qw(
	allowed_actions
	enabled_repositories
	selected_actions_url
	selected_repositories_url
	sha_pinning_required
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
	my $permissions = $class->new( { %permissions } );
	isa_ok $permissions, $class;
	is_deeply [ sort keys $permissions->%* ], [ @fields ], 'keeps every field';

	my $minimal = $class->new( { enabled_repositories => 'none' } );
	isa_ok $minimal, $class, 'only the required field';
	is_deeply [ keys $minimal->%* ], [ 'enabled_repositories' ], 'minimal has one field';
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
	my %missing = %permissions;
	delete $missing{enabled_repositories};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing enabled_repositories returns nothing';
	is scalar @warnings, 1, 'missing enabled_repositories warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $permissions = $class->new( { %permissions } );
	is $permissions->enabled_repositories, 'selected', 'enabled_repositories';
	is $permissions->selected_repositories_url, 'https://api.github.com/orgs/octo-org/actions/permissions/repositories', 'selected_repositories_url';
	is $permissions->allowed_actions, 'selected', 'allowed_actions';
	is $permissions->selected_actions_url, 'https://api.github.com/orgs/octo-org/actions/permissions/selected-actions', 'selected_actions_url';
	ok $permissions->sha_pinning_required, 'sha_pinning_required';

	my $minimal = $class->new( { enabled_repositories => 'all' } );
	ok ! defined $minimal->allowed_actions, 'missing allowed_actions is undef';
	};

=item * unknown keys

A key that is not a permissions field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $permissions = $class->new( { enabled_repositories => 'all', bogus => 1 } );
	is_deeply [ keys $permissions->%* ], [ 'enabled_repositories' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::ActionsPermissions>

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
