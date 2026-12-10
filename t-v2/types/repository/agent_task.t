#!perl

=encoding utf8

=head1 NAME

agent_task.t - test Ghojo::Type::Repository::AgentTask

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::AgentTask>, which holds a
Copilot cloud agent task in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::AgentTask';

my %required = (
	id         => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
	state      => 'queued',
	created_at => '2025-01-01T00:00:00Z',
	);

my %full = (
	%required,
	url                => 'https://api.github.com/agents/repos/octocat/hello-world/tasks/a1b2c3d4-e5f6-7890-abcd-ef1234567890',
	html_url           => 'https://github.com/octocat/hello-world/copilot/tasks/a1b2c3d4-e5f6-7890-abcd-ef1234567890',
	name               => 'Fix the login button on the homepage',
	creator            => { id => 1 },
	creator_type       => 'user',
	user_collaborators => [ { id => 2 } ],
	owner              => { id => 3 },
	repository         => { id => 1296269 },
	session_count      => 1,
	artifacts          => [
		{ provider => 'github', type => 'pull',   data => { id => 42, global_id => 'PR_kwDOAbc' } },
		{ provider => 'github', type => 'branch', data => { head_ref => 'copilot/fix-login', base_ref => 'main' } },
		],
	archived_at        => '2025-01-03T00:00:00Z',
	updated_at         => '2025-01-02T00:00:00Z',
	custom_agent       => { id => 'my-custom-agent' },
	sessions           => [ { id => 'session-1', state => 'completed', created_at => '2025-01-01T00:00:00Z' } ],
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
		my $task = $class->new( { $hash->%* } );
		isa_ok $task, $class, $name;
		is_deeply [ sort keys $task->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value. C<creator> and C<owner>
are L<Ghojo::Type::User>, C<repository> is a L<Ghojo::Type::Repository>,
and the timestamps are L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $task = $class->new( { %full } );
	is $task->id, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'id';
	is $task->state, 'queued', 'state';
	is $task->url, 'https://api.github.com/agents/repos/octocat/hello-world/tasks/a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'url';
	is $task->html_url, 'https://github.com/octocat/hello-world/copilot/tasks/a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'html_url';
	is $task->name, 'Fix the login button on the homepage', 'name';
	is $task->creator_type, 'user', 'creator_type';
	is $task->session_count, 1, 'session_count';
	is $task->custom_agent->{id}, 'my-custom-agent', 'custom_agent id';

	isa_ok $task->creator, 'Ghojo::Type::User', 'creator';
	is $task->creator->id, 1, 'creator id';
	isa_ok $task->owner, 'Ghojo::Type::User', 'owner';
	is $task->owner->id, 3, 'owner id';
	isa_ok $task->repository, 'Ghojo::Type::Repository', 'repository';
	is $task->repository->id, 1296269, 'repository id';

	is scalar $task->user_collaborators->@*, 1, 'one collaborator';
	is $task->user_collaborators->[0]{id}, 2, 'collaborator id';

	is scalar $task->artifacts->@*, 2, 'two artifacts';
	is $task->artifacts->[0]{type}, 'pull', 'first artifact type';
	is $task->artifacts->[0]{data}{id}, 42, 'pull artifact id';
	is $task->artifacts->[1]{type}, 'branch', 'second artifact type';
	is $task->artifacts->[1]{data}{head_ref}, 'copilot/fix-login', 'branch artifact head_ref';
	is $task->artifacts->[1]{data}{base_ref}, 'main', 'branch artifact base_ref';

	is scalar $task->sessions->@*, 1, 'one session';
	is $task->sessions->[0]{id}, 'session-1', 'session id';

	isa_ok $task->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $task->created_at->moment, '2025-01-01T00:00:00Z', 'created_at keeps the moment';
	isa_ok $task->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $task->updated_at->moment, '2025-01-02T00:00:00Z', 'updated_at keeps the moment';
	isa_ok $task->archived_at, 'Ghojo::Type::Value::DateTime', 'archived_at';
	is $task->archived_at->moment, '2025-01-03T00:00:00Z', 'archived_at keeps the moment';

	my $active = $class->new( { %required, archived_at => undef } );
	isa_ok $active, $class, 'with undefined archived_at';
	ok ! defined $active->archived_at, 'undefined archived_at stays undefined';
	ok ! defined $active->creator, 'no creator without one';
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
		my $task = $class->new( \%hash );
		ok ! defined $task, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a task field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $task = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $task->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::AgentTask>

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
