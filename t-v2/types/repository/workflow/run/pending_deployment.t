#!perl

=encoding utf8

=head1 NAME

pending_deployment.t - test Ghojo::Type::Repository::Workflow::Run::PendingDeployment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run::PendingDeployment>,
which holds a deployment in a workflow run that waits for approval.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Run::PendingDeployment';

my %pending = (
	environment => {
		id       => 161088068,
		node_id  => 'MDExOkVudmlyb25tZW50MTYxMDg4MDY4',
		name     => 'staging',
		url      => 'https://api.github.com/repos/github/hello-world/environments/staging',
		html_url => 'https://github.com/github/hello-world/deployments/activity_log?environments_filter=staging',
		},
	wait_timer               => 30,
	wait_timer_started_at    => '2020-11-23T22:00:40Z',
	current_user_can_approve => true,
	reviewers                => [
		{ type => 'User', reviewer => { login => 'octocat', id => 1 } },
		{ type => 'Team', reviewer => { name => 'Justice League', id => 2 } },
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $pending = $class->new( { %pending } );
	isa_ok $pending, $class;
	is_deeply [ sort keys $pending->%* ], [ qw(current_user_can_approve environment reviewers wait_timer wait_timer_started_at) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value. The environment and
the reviewers stay hash references.

=cut

subtest 'fields' => sub {
	my $pending = $class->new( { %pending } );
	is $pending->wait_timer, 30, 'wait_timer';
	ok $pending->current_user_can_approve, 'current_user_can_approve';

	is ref $pending->environment, 'HASH', 'environment is a hash';
	is $pending->environment->{name}, 'staging', 'environment name';
	is $pending->environment->{id}, 161088068, 'environment id';

	is scalar $pending->reviewers->@*, 2, 'two reviewers';
	is $pending->reviewers->[0]{type}, 'User', 'first reviewer type';
	is $pending->reviewers->[0]{reviewer}{login}, 'octocat', 'first reviewer login';
	is $pending->reviewers->[1]{type}, 'Team', 'second reviewer type';
	};

=item * timestamps

C<wait_timer_started_at> is a L<Ghojo::Type::Value::DateTime>, and an
undefined one stays undefined.

=cut

subtest 'timestamps' => sub {
	my $pending = $class->new( { %pending } );
	isa_ok $pending->wait_timer_started_at, 'Ghojo::Type::Value::DateTime', 'wait_timer_started_at';
	is $pending->wait_timer_started_at->as_utc_string, '2020-11-23T22:00:40Z', 'wait_timer_started_at keeps the time';

	my $no_timer = $class->new( { %pending, wait_timer_started_at => undef } );
	isa_ok $no_timer, $class, 'undefined wait_timer_started_at';
	ok ! defined $no_timer->wait_timer_started_at, 'undefined wait_timer_started_at stays undefined';
	};

=item * missing required fields

Without one of its fields, C<new> warns and returns nothing. With no
argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( qw(current_user_can_approve environment reviewers wait_timer wait_timer_started_at) ) {
		my %hash = %pending;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $pending = $class->new( \%hash );
		ok ! defined $pending, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';
	};

=item * unknown keys

A key that is not a pending deployment field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pending = $class->new( { %pending, bogus => 1 } );
	is_deeply [ sort keys $pending->%* ], [ qw(current_user_can_approve environment reviewers wait_timer wait_timer_started_at) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run::PendingDeployment>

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
