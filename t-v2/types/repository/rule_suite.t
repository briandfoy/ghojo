#!perl

=encoding utf8

=head1 NAME

rule_suite.t - test Ghojo::Type::Repository::RuleSuite

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::RuleSuite>, which holds
how the rules judged one push to a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::RuleSuite';

my %listed = (
	id                => 21,
	actor_id          => 12,
	actor_name        => 'octocat',
	before_sha        => '893f768e172fb1bc9c5d6f3dd48557e45f14e01d',
	after_sha         => 'dedd88641a362b6b4ea872da4847d6131a164d01',
	ref               => 'refs/heads/main',
	repository_id     => 404,
	repository_name   => 'Hello-World',
	pushed_at         => '2026-12-01T12:00:00Z',
	result            => 'bypass',
	evaluation_result => 'fail',
	);

my %full = (
	%listed,
	rule_evaluations => [
		{
		rule_source => { type => 'ruleset', id => 2, name => 'Main branch' },
		enforcement => 'active',
		result      => 'fail',
		rule_type   => 'commit_message_pattern',
		metadata    => undef,
		details     => 'Commit message must start with a ticket number.',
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

The object keeps every field it is given, as a rule suite in a list
and as one rule suite, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ listed => \%listed ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $suite = $class->new( { $hash->%* } );
		isa_ok $suite, $class, $name;
		is_deeply [ sort keys $suite->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, C<pushed_at> is a
L<Ghojo::Type::Value::DateTime>, and a rule suite in a list has no
rule evaluations.

=cut

subtest 'fields' => sub {
	my $suite = $class->new( { %full } );
	is $suite->id, 21, 'id';
	is $suite->actor_id, 12, 'actor_id';
	is $suite->actor_name, 'octocat', 'actor_name';
	is $suite->before_sha, '893f768e172fb1bc9c5d6f3dd48557e45f14e01d', 'before_sha';
	is $suite->after_sha, 'dedd88641a362b6b4ea872da4847d6131a164d01', 'after_sha';
	is $suite->ref, 'refs/heads/main', 'ref';
	is $suite->repository_id, 404, 'repository_id';
	is $suite->repository_name, 'Hello-World', 'repository_name';
	is $suite->result, 'bypass', 'result';
	is $suite->evaluation_result, 'fail', 'evaluation_result';

	isa_ok $suite->pushed_at, 'Ghojo::Type::Value::DateTime', 'pushed_at';
	is $suite->pushed_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'pushed_at time';

	is scalar $suite->rule_evaluations->@*, 1, 'one rule evaluation';
	is $suite->rule_evaluations->[0]{rule_type}, 'commit_message_pattern', 'rule evaluation rule_type';
	is $suite->rule_evaluations->[0]{rule_source}{name}, 'Main branch', 'rule evaluation source name';

	my $listed = $class->new( { %listed } );
	ok ! defined $listed->rule_evaluations, 'listed has no rule evaluations';

	my $no_actor = $class->new( { %listed, actor_id => undef, actor_name => undef, evaluation_result => undef } );
	ok ! defined $no_actor->actor_id, 'undefined actor_id stays undefined';
	ok ! defined $no_actor->actor_name, 'undefined actor_name stays undefined';
	ok ! defined $no_actor->evaluation_result, 'undefined evaluation_result stays undefined';
	};

=item * unknown keys

A key that is not a rule suite field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $suite = $class->new( { id => 21, bogus => 1 } );
	is_deeply [ keys $suite->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::RuleSuite>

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
