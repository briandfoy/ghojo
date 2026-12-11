#!perl

=encoding utf8

=head1 NAME

agent_merge.t - test Ghojo::Type::Repository::PullRequest::AgentMerge

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest::AgentMerge>,
which holds a pull request's Agent Merge configuration.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::AgentMerge';

my %enrolled = (
	allowed_actions => [ 'fix_ci', 'resolve_merge_conflicts' ],
	created_at      => '2026-09-09T12:00:00Z',
	updated_at      => '2026-09-09T13:00:00Z',
	user            => { id => 9876 },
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
	my $agent_merge = $class->new( { %enrolled } );
	isa_ok $agent_merge, $class;
	is_deeply [ sort keys $agent_merge->%* ], [ qw(allowed_actions created_at updated_at user) ], 'keeps every field';
	};

=item * required fields

With no argument, or without one of C<allowed_actions>, C<created_at>,
C<updated_at>, or C<user>, C<new> warns and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <allowed_actions>/, 'warning names allowed_actions';

	@warnings = ();
	my %no_user = %enrolled;
	delete $no_user{user};
	my $missing = $class->new( { %no_user } );
	ok ! defined $missing, 'missing user returns nothing';
	is scalar @warnings, 1, 'missing user warns once';
	like $warnings[0], qr/missing required key <user>/, 'warning names user';
	like $warnings[0], qr/\QGhojo::Type::Repository::PullRequest::AgentMerge\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $agent_merge = $class->new( { %enrolled } );
	is_deeply $agent_merge->allowed_actions, [ 'fix_ci', 'resolve_merge_conflicts' ], 'allowed_actions';

	isa_ok $agent_merge->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $agent_merge->created_at->moment, '2026-09-09T12:00:00Z', 'created_at keeps the moment';

	isa_ok $agent_merge->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $agent_merge->updated_at->moment, '2026-09-09T13:00:00Z', 'updated_at keeps the moment';

	is ref $agent_merge->user, 'HASH', 'user is a hash reference';
	is $agent_merge->user->{id}, 9876, 'user id';

	my $one = $class->new( { %enrolled, allowed_actions => [ 'fix_ci' ] } );
	is_deeply $one->allowed_actions, [ 'fix_ci' ], 'one allowed action';
	};

=item * unknown keys

A key that is not an Agent Merge configuration field is left out, with
a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $agent_merge = $class->new( { %enrolled, bogus => 1 } );
	is_deeply [ sort keys $agent_merge->%* ], [ qw(allowed_actions created_at updated_at user) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::AgentMerge>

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
