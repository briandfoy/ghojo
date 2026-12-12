#!perl

=encoding utf8

=head1 NAME

fork_pr_workflows_private_repos.t - test Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos>,
which holds how workflows from fork pull requests run in private
repositories.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos';

my %settings = (
	run_workflows_from_fork_pull_requests  => true,
	send_write_tokens_to_workflows         => false,
	send_secrets_and_variables             => false,
	require_approval_for_fork_pr_workflows => true,
	);

my @fields = qw(
	require_approval_for_fork_pr_workflows
	run_workflows_from_fork_pull_requests
	send_secrets_and_variables
	send_write_tokens_to_workflows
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
	my $settings = $class->new( { %settings } );
	isa_ok $settings, $class;
	is_deeply [ sort keys $settings->%* ], [ @fields ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<send_secrets_and_variables>, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <require_approval_for_fork_pr_workflows>/, 'warning names require_approval_for_fork_pr_workflows';

	@warnings = ();
	my %missing = %settings;
	delete $missing{send_secrets_and_variables};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing send_secrets_and_variables returns nothing';
	is scalar @warnings, 1, 'missing send_secrets_and_variables warns once';
	like $warnings[0], qr/missing required key <send_secrets_and_variables>/, 'warning names send_secrets_and_variables';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $settings = $class->new( { %settings } );
	ok $settings->run_workflows_from_fork_pull_requests, 'run_workflows_from_fork_pull_requests';
	ok ! $settings->send_write_tokens_to_workflows, 'send_write_tokens_to_workflows';
	ok ! $settings->send_secrets_and_variables, 'send_secrets_and_variables';
	ok $settings->require_approval_for_fork_pr_workflows, 'require_approval_for_fork_pr_workflows';
	};

=item * unknown keys

A key that is not one of these settings is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $settings = $class->new( { %settings, bogus => 1 } );
	is_deeply [ sort keys $settings->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Actions::ForkPrWorkflowsPrivateRepos>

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
