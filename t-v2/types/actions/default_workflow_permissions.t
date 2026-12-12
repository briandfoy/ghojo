#!perl

=encoding utf8

=head1 NAME

default_workflow_permissions.t - test Ghojo::Type::Actions::DefaultWorkflowPermissions

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Actions::DefaultWorkflowPermissions>,
which holds the default permissions of a workflow's C<GITHUB_TOKEN>.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Actions::DefaultWorkflowPermissions';

my %permissions = (
	default_workflow_permissions     => 'read',
	can_approve_pull_request_reviews => false,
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
	my $permissions = $class->new( { %permissions } );
	isa_ok $permissions, $class;
	is_deeply [ sort keys $permissions->%* ],
		[ qw(can_approve_pull_request_reviews default_workflow_permissions) ],
		'keeps every field';
	};

=item * required fields

With no argument, or without C<default_workflow_permissions>, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <can_approve_pull_request_reviews>/, 'warning names can_approve_pull_request_reviews';

	@warnings = ();
	my $missing = $class->new( { can_approve_pull_request_reviews => true } );
	ok ! defined $missing, 'missing default_workflow_permissions returns nothing';
	is scalar @warnings, 1, 'missing default_workflow_permissions warns once';
	like $warnings[0], qr/missing required key <default_workflow_permissions>/, 'warning names default_workflow_permissions';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $permissions = $class->new( { %permissions } );
	is $permissions->default_workflow_permissions, 'read', 'default_workflow_permissions';
	ok ! $permissions->can_approve_pull_request_reviews, 'can_approve_pull_request_reviews is false';

	my $write = $class->new( {
		default_workflow_permissions     => 'write',
		can_approve_pull_request_reviews => true,
		} );
	is $write->default_workflow_permissions, 'write', 'write permissions';
	ok $write->can_approve_pull_request_reviews, 'can_approve_pull_request_reviews is true';
	};

=item * unknown keys

A key that is not a default-workflow-permissions field is left out,
with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $permissions = $class->new( { %permissions, bogus => 1 } );
	is_deeply [ sort keys $permissions->%* ],
		[ qw(can_approve_pull_request_reviews default_workflow_permissions) ],
		'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Actions::DefaultWorkflowPermissions>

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
