#!perl

=encoding utf8

=head1 NAME

ruleset.t - test Ghojo::Type::Ruleset

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Ruleset>, which holds a repository or
organization ruleset.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Ruleset';

my %ruleset = (
	id                      => 42,
	name                    => 'Main branch',
	target                  => 'branch',
	source_type             => 'Repository',
	source                  => 'octocat/Hello-World',
	enforcement             => 'active',
	bypass_actors           => [ { actor_id => 234, actor_type => 'Team', bypass_mode => 'always' } ],
	current_user_can_bypass => 'never',
	node_id                 => 'RRS_lACkVUDAQ0',
	_links                  => {
		self => { href => 'https://api.github.com/repos/octocat/Hello-World/rulesets/42' },
		html => { href => 'https://github.com/octocat/Hello-World/rules/42' },
		},
	conditions              => { ref_name => { include => [ '~DEFAULT_BRANCH' ], exclude => [] } },
	rules                   => [
		{ type => 'deletion' },
		{ type => 'commit_message_pattern', parameters => { operator => 'starts_with', pattern => 'JIRA-' } },
		],
	created_at              => '2026-11-01T12:00:00Z',
	updated_at              => '2026-12-01T12:00:00Z',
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
	my $ruleset = $class->new( { %ruleset } );
	isa_ok $ruleset, $class;
	is_deeply [ sort keys $ruleset->%* ], [ sort keys %ruleset ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, the rules are
L<Ghojo::Type::Ruleset::Rule> objects, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $ruleset = $class->new( { %ruleset } );
	is $ruleset->id, 42, 'id';
	is $ruleset->name, 'Main branch', 'name';
	is $ruleset->target, 'branch', 'target';
	is $ruleset->source_type, 'Repository', 'source_type';
	is $ruleset->source, 'octocat/Hello-World', 'source';
	is $ruleset->enforcement, 'active', 'enforcement';
	is $ruleset->current_user_can_bypass, 'never', 'current_user_can_bypass';
	is $ruleset->node_id, 'RRS_lACkVUDAQ0', 'node_id';
	is $ruleset->bypass_actors->[0]{actor_type}, 'Team', 'bypass actor type';
	is $ruleset->{_links}{self}{href},'https://api.github.com/repos/octocat/Hello-World/rulesets/42', '_links self';
	is_deeply $ruleset->conditions->{ref_name}{include}, [ '~DEFAULT_BRANCH' ], 'conditions';

	is scalar $ruleset->rules->@*, 2, 'two rules';
	isa_ok $ruleset->rules->[0], 'Ghojo::Type::Ruleset::Rule', 'first rule';
	is $ruleset->rules->[0]->type, 'deletion', 'first rule type';
	isa_ok $ruleset->rules->[1], 'Ghojo::Type::Ruleset::Rule', 'second rule';
	is $ruleset->rules->[1]->parameters->{pattern}, 'JIRA-', 'second rule pattern';

	isa_ok $ruleset->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $ruleset->created_at->moment, Time::Moment->from_string( '2026-11-01T12:00:00Z' ), 'created_at time';
	isa_ok $ruleset->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $ruleset->updated_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'updated_at time';

	my $no_conditions = $class->new( { %ruleset, conditions => undef } );
	ok ! defined $no_conditions->conditions, 'undefined conditions stays undefined';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $ruleset = $class->new;
	ok ! defined $ruleset, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(id name source enforcement) ) {
		my %missing = %ruleset;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $ruleset = $class->new( { %missing } );
		ok ! defined $ruleset, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a ruleset field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $ruleset = $class->new( { %ruleset, bogus => 1 } );
	is_deeply [ sort keys $ruleset->%* ], [ sort keys %ruleset ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Ruleset>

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
