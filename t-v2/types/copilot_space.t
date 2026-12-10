#!perl

=encoding utf8

=head1 NAME

copilot_space.t - test Ghojo::Type::CopilotSpace

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CopilotSpace>, which holds a Copilot
Space.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CopilotSpace';

my %required = (
	id         => 84,
	number     => 3,
	name       => 'Team Planning Space',
	base_role  => 'no_access',
	owner      => { login => 'octo-org', id => 1, type => 'Organization' },
	creator    => { login => 'defunkt', id => 2, type => 'User' },
	created_at => '2023-02-15T08:30:00Z',
	updated_at => '2023-02-15T14:45:00Z',
	html_url   => 'https://github.com/copilot/spaces/octo-org/3',
	api_url    => 'https://api.github.com/organizations/1/copilot-spaces/3',
	);

my %full = (
	%required,
	description          => 'Organization space for team planning and coordination',
	general_instructions => 'Help the team with agile planning',
	resources_attributes => [
		{
			id            => 123,
			resource_type => 'github_file',
			metadata      => { repository_id => 456, file_path => 'docs/planning.md' },
			},
		{
			id            => 124,
			resource_type => 'free_text',
			metadata      => { name => 'Team Guidelines', text => 'Our team follows agile methodology' },
			},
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $space = $class->new( { $hash->%* } );
		isa_ok $space, $class, $name;
		is_deeply [ sort keys $space->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value. C<creator> is a
L<Ghojo::Type::User>, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $space = $class->new( { %full } );
	is $space->id, 84, 'id';
	is $space->number, 3, 'number';
	is $space->name, 'Team Planning Space', 'name';
	is $space->base_role, 'no_access', 'base_role';
	is $space->description, 'Organization space for team planning and coordination', 'description';
	is $space->general_instructions, 'Help the team with agile planning', 'general_instructions';
	is $space->html_url, 'https://github.com/copilot/spaces/octo-org/3', 'html_url';
	is $space->api_url, 'https://api.github.com/organizations/1/copilot-spaces/3', 'api_url';

	isa_ok $space->creator, 'Ghojo::Type::User', 'creator';
	is $space->creator->login, 'defunkt', 'creator login';

	isa_ok $space->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $space->created_at->moment, '2023-02-15T08:30:00Z', 'created_at keeps the moment';
	isa_ok $space->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $space->updated_at->moment, '2023-02-15T14:45:00Z', 'updated_at keeps the moment';

	is scalar $space->resources_attributes->@*, 2, 'two resources';
	is $space->resources_attributes->[0]{resource_type}, 'github_file', 'first resource_type';
	is $space->resources_attributes->[0]{metadata}{file_path}, 'docs/planning.md', 'first file_path';
	is $space->resources_attributes->[1]{metadata}{name}, 'Team Guidelines', 'second name';

	my $bare = $class->new( { %required, description => undef, general_instructions => undef } );
	isa_ok $bare, $class, 'with undefined nullable fields';
	ok ! defined $bare->description, 'undefined description stays undefined';
	ok ! defined $bare->general_instructions, 'undefined general_instructions stays undefined';
	};

=item * owner

An organization owner is a L<Ghojo::Type::Organization>, and a user
owner is a L<Ghojo::Type::User>.

=cut

subtest 'owner' => sub {
	my $org_space = $class->new( { %required } );
	isa_ok $org_space->owner, 'Ghojo::Type::Organization', 'organization owner';
	is $org_space->owner->login, 'octo-org', 'organization owner login';

	my $user_space = $class->new( { %required, owner => { login => 'octocat', id => 3, type => 'User' } } );
	isa_ok $user_space->owner, 'Ghojo::Type::User', 'user owner';
	ok ! $user_space->owner->isa( 'Ghojo::Type::Organization' ), 'user owner is not an organization';
	is $user_space->owner->login, 'octocat', 'user owner login';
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
		my $space = $class->new( \%hash );
		ok ! defined $space, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a space field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $space = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $space->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CopilotSpace>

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
