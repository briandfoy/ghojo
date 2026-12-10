#!perl

=encoding utf8

=head1 NAME

variant_analysis.t - test Ghojo::Type::Repository::VariantAnalysis

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::VariantAnalysis>, which
holds a run of a CodeQL query against one or more repositories.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::VariantAnalysis';

my %required = (
	id              => 1,
	controller_repo => {
		id        => 1296269,
		name      => 'Hello-World',
		full_name => 'octocat/Hello-World',
		owner     => { login => 'octocat', id => 1 },
		private   => false,
		},
	actor           => { login => 'octocat', id => 1, type => 'User' },
	query_language  => 'python',
	query_pack_url  => 'https://www.example.com',
	status          => 'succeeded',
	);

my %full = (
	%required,
	created_at              => '2022-09-12T12:14:32Z',
	updated_at              => '2022-09-12T12:14:32Z',
	completed_at            => '2022-09-12T13:15:33Z',
	actions_workflow_run_id => 3453588,
	failure_reason          => 'internal_error',
	scanned_repositories    => [
		{
			repository => {
				id        => 1296269,
				name      => 'Hello-World',
				full_name => 'octocat/Hello-World',
				private   => false,
				},
			analysis_status        => 'succeeded',
			result_count           => 532,
			artifact_size_in_bytes => 12345,
			},
		],
	skipped_repositories    => {
		access_mismatch_repos => {
			repository_count => 1,
			repositories     => [
				{ id => 1, name => 'octo-repo1', full_name => 'octo-org/octo-repo1', private => false },
				],
			},
		not_found_repos => {
			repository_count      => 2,
			repository_full_names => [ 'octo-org/octo-repo4', 'octo-org/octo-repo5' ],
			},
		no_codeql_db_repos => { repository_count => 0, repositories => [] },
		over_limit_repos   => { repository_count => 0, repositories => [] },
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $analysis = $class->new( { $hash->%* } );
		isa_ok $analysis, $class, $name;
		is_deeply [ sort keys $analysis->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<actor> is a
L<Ghojo::Type::User>, C<controller_repo> is a L<Ghojo::Type::Repository>,
and the times are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $analysis = $class->new( { %full } );
	is $analysis->id, 1, 'id';
	is $analysis->query_language, 'python', 'query_language';
	is $analysis->query_pack_url, 'https://www.example.com', 'query_pack_url';
	is $analysis->status, 'succeeded', 'status';
	is $analysis->actions_workflow_run_id, 3453588, 'actions_workflow_run_id';
	is $analysis->failure_reason, 'internal_error', 'failure_reason';

	isa_ok $analysis->actor, 'Ghojo::Type::User', 'actor';
	is $analysis->actor->login, 'octocat', 'actor login';

	isa_ok $analysis->controller_repo, 'Ghojo::Type::Repository', 'controller_repo';
	is $analysis->controller_repo->full_name, 'octocat/Hello-World', 'controller_repo full_name';

	foreach my $field ( qw(created_at updated_at completed_at) ) {
		isa_ok $analysis->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $analysis->created_at->moment, '2022-09-12T12:14:32Z', 'created_at keeps the moment';
	is $analysis->completed_at->moment, '2022-09-12T13:15:33Z', 'completed_at keeps the moment';

	is scalar $analysis->scanned_repositories->@*, 1, 'one scanned repository';
	is $analysis->scanned_repositories->[0]{repository}{full_name}, 'octocat/Hello-World', 'scanned repository full_name';
	is $analysis->scanned_repositories->[0]{analysis_status}, 'succeeded', 'scanned analysis_status';
	is $analysis->scanned_repositories->[0]{result_count}, 532, 'scanned result_count';

	my $skipped = $analysis->skipped_repositories;
	is $skipped->{access_mismatch_repos}{repository_count}, 1, 'access_mismatch_repos count';
	is $skipped->{access_mismatch_repos}{repositories}[0]{full_name}, 'octo-org/octo-repo1', 'access_mismatch_repos name';
	is_deeply $skipped->{not_found_repos}{repository_full_names}, [ 'octo-org/octo-repo4', 'octo-org/octo-repo5' ], 'not_found_repos names';

	my $running = $class->new( { %required, completed_at => undef } );
	isa_ok $running, $class, 'with undefined completed_at';
	ok ! defined $running->completed_at, 'undefined completed_at stays undefined';
	ok ! defined $running->failure_reason, 'failure_reason not sent is undefined';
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
		my $analysis = $class->new( \%hash );
		ok ! defined $analysis, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a variant analysis field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $analysis = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $analysis->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::VariantAnalysis>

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
