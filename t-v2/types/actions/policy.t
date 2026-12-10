#!perl

=encoding utf8

=head1 NAME

policy.t - test Ghojo::Type::Actions::Policy

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Actions::Policy>, which holds an
Actions policy for an organization or a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Actions::Policy';

my %required = (
	id          => 1,
	name        => 'Restrict workflow modifications',
	target      => 'actions',
	source_type => 'Organization',
	source      => 'octo-org',
	enforcement => 'active',
	);

my %full = (
	%required,
	conditions => {
		repository_name => {
			include => [ 'octo-repo' ],
			exclude => [],
			},
		},
	rules => [
		{
			type       => 'restrict_actions_actors',
			parameters => {
				allowed_actors => [ { id => 1234, type => 'Team' } ],
				},
			},
		],
	node_id    => 'RUL_lA',
	_links     => {
		self => { href => 'https://api.github.com/orgs/octo-org/actions/policies/1' },
		html => { href => 'https://github.com/organizations/octo-org/settings/actions/policies/1' },
		},
	created_at => '2024-01-15T10:30:00Z',
	updated_at => '2024-01-16T11:45:00Z',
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
		my $policy = $class->new( { $hash->%* } );
		isa_ok $policy, $class, $name;
		is_deeply [ sort keys $policy->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $policy = $class->new( { %full } );
	is $policy->id, 1, 'id';
	is $policy->name, 'Restrict workflow modifications', 'name';
	is $policy->target, 'actions', 'target';
	is $policy->source_type, 'Organization', 'source_type';
	is $policy->source, 'octo-org', 'source';
	is $policy->enforcement, 'active', 'enforcement';
	is $policy->node_id, 'RUL_lA', 'node_id';
	is_deeply $policy->conditions->{repository_name}{include}, [ 'octo-repo' ], 'conditions';
	is $policy->rules->[0]{type}, 'restrict_actions_actors', 'rules';
	is $policy->{_links}{self}{href}, 'https://api.github.com/orgs/octo-org/actions/policies/1', '_links';

	my $bare = $class->new( { %required } );
	ok ! defined $bare->conditions, 'no conditions stays undefined';
	ok ! defined $bare->rules, 'no rules stays undefined';
	};

=item * timestamps

The timestamp fields are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'timestamps' => sub {
	my $policy = $class->new( { %full } );
	isa_ok $policy->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $policy->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $policy->created_at->as_utc_string, '2024-01-15T10:30:00Z', 'created_at value';
	is $policy->updated_at->as_utc_string, '2024-01-16T11:45:00Z', 'updated_at value';
	};

=item * missing required field

C<new> returns undef, with a warning, when a required field is missing,
and when it is given nothing.

=cut

subtest 'missing required field' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $policy = $class->new( \%hash );
		ok ! defined $policy, "undef without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a policy field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $policy = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $policy->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Actions::Policy>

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
