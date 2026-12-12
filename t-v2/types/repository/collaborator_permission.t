#!perl

=encoding utf8

=head1 NAME

collaborator_permission.t - test Ghojo::Type::Repository::CollaboratorPermission

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CollaboratorPermission>,
which holds what a person may do in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CollaboratorPermission';

my %required = (
	permission => 'admin',
	role_name  => 'admin',
	user       => {
		login       => 'octocat',
		id          => 1,
		node_id     => 'MDQ6VXNlcjE=',
		type        => 'User',
		site_admin  => false,
		permissions => { admin => true, maintain => true, push => true, triage => true, pull => true },
		role_name   => 'admin',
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
	my $access = $class->new( { %required } );
	isa_ok $access, $class;
	is_deeply [ sort keys $access->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, C<user> is a
L<Ghojo::Type::User>, and a C<user> of C<undef> stays undefined.

=cut

subtest 'fields' => sub {
	my $access = $class->new( { %required } );
	is $access->permission, 'admin', 'permission';
	is $access->role_name, 'admin', 'role_name';
	isa_ok $access->user, 'Ghojo::Type::User', 'user';
	is $access->user->login, 'octocat', 'user login';
	is $access->user->role_name, 'admin', 'user role_name';
	ok $access->user->permissions->{push}, 'user permissions';

	my $nobody = $class->new( { %required, user => undef } );
	isa_ok $nobody, $class, 'with undefined user';
	ok ! defined $nobody->user, 'undefined user stays undefined';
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
		my $access = $class->new( \%hash );
		ok ! defined $access, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a collaborator permission field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $access = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $access->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CollaboratorPermission>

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
