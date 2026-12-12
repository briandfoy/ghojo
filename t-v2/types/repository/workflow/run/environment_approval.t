#!perl

=encoding utf8

=head1 NAME

environment_approval.t - test Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval>,
which holds one review in the review history of a workflow run.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval';

my %approval = (
	environments => [
		{
		id         => 161088068,
		node_id    => 'MDExOkVudmlyb25tZW50MTYxMDg4MDY4',
		name       => 'staging',
		url        => 'https://api.github.com/repos/github/hello-world/environments/staging',
		html_url   => 'https://github.com/github/hello-world/deployments/activity_log?environments_filter=staging',
		created_at => '2020-11-23T22:00:40Z',
		updated_at => '2020-11-23T22:00:40Z',
		},
		],
	state   => 'approved',
	user    => { login => 'octocat', id => 1, type => 'User' },
	comment => 'Ship it!',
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
	my $approval = $class->new( { %approval } );
	isa_ok $approval, $class;
	is_deeply [ sort keys $approval->%* ], [ qw(comment environments state user) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the environments
stay hash references.

=cut

subtest 'fields' => sub {
	my $approval = $class->new( { %approval } );
	is $approval->state, 'approved', 'state';
	is $approval->comment, 'Ship it!', 'comment';

	is scalar $approval->environments->@*, 1, 'one environment';
	is ref $approval->environments->[0], 'HASH', 'environment is a hash';
	is $approval->environments->[0]{name}, 'staging', 'environment name';
	is $approval->environments->[0]{created_at}, '2020-11-23T22:00:40Z', 'environment time stays a string';
	};

=item * user

The C<user> is a L<Ghojo::Type::User>.

=cut

subtest 'user' => sub {
	my $approval = $class->new( { %approval } );
	isa_ok $approval->user, 'Ghojo::Type::User', 'user';
	is $approval->user->login, 'octocat', 'user login';
	};

=item * missing required fields

Without one of its fields, C<new> warns and returns nothing. With no
argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( qw(comment environments state user) ) {
		my %hash = %approval;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $approval = $class->new( \%hash );
		ok ! defined $approval, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';
	};

=item * unknown keys

A key that is not an approval field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $approval = $class->new( { %approval, bogus => 1 } );
	is_deeply [ sort keys $approval->%* ], [ qw(comment environments state user) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Run::EnvironmentApproval>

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
