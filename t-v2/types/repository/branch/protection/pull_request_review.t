#!perl

=encoding utf8

=head1 NAME

pull_request_review.t - test Ghojo::Type::Repository::Branch::Protection::PullRequestReview

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>,
which holds the pull request reviews a protected branch requires.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch::Protection::PullRequestReview';

my %required = (
	dismiss_stale_reviews      => true,
	require_code_owner_reviews => false,
	);

my %full = (
	%required,
	url                             => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_pull_request_reviews',
	required_approving_review_count => 2,
	require_last_push_approval      => true,
	dismissal_restrictions          => {
		url       => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/dismissal_restrictions',
		users_url => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/dismissal_restrictions/users',
		teams_url => 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/dismissal_restrictions/teams',
		users     => [ { login => 'octocat', id => 1 } ],
		teams     => [ { slug => 'justice-league', id => 1 } ],
		apps      => [],
		},
	bypass_pull_request_allowances  => {
		users => [ { login => 'hubot', id => 2 } ],
		teams => [],
		apps  => [ { slug => 'octoapp', id => 3 } ],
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $reviews = $class->new( { %full } );
	isa_ok $reviews, $class;
	is_deeply [ sort keys $reviews->%* ], [ sort keys %full ], 'keeps every field';

	my $minimal = $class->new( { %required } );
	isa_ok $minimal, $class;
	is_deeply [ sort keys $minimal->%* ], [ sort keys %required ], 'keeps only the required fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $reviews = $class->new( { %full } );
	ok $reviews->dismiss_stale_reviews, 'dismiss_stale_reviews';
	ok ! $reviews->require_code_owner_reviews, 'require_code_owner_reviews';
	is $reviews->url, 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/required_pull_request_reviews', 'url';
	is $reviews->required_approving_review_count, 2, 'required_approving_review_count';
	ok $reviews->require_last_push_approval, 'require_last_push_approval';

	my $restrictions = $reviews->dismissal_restrictions;
	is $restrictions->{users_url}, 'https://api.github.com/repos/octocat/Hello-World/branches/master/protection/dismissal_restrictions/users', 'dismissal_restrictions users_url';
	is $restrictions->{users}[0]{login}, 'octocat', 'dismissal_restrictions user';
	is $restrictions->{teams}[0]{slug}, 'justice-league', 'dismissal_restrictions team';

	my $allowances = $reviews->bypass_pull_request_allowances;
	is $allowances->{users}[0]{login}, 'hubot', 'bypass_pull_request_allowances user';
	is $allowances->{apps}[0]{slug}, 'octoapp', 'bypass_pull_request_allowances app';

	my $minimal = $class->new( { %required } );
	ok ! defined $minimal->url, 'url is undef when absent';
	ok ! defined $minimal->required_approving_review_count, 'required_approving_review_count is undef when absent';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %full;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $reviews = $class->new( \%hash );
		ok ! defined $reviews, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a review settings field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $reviews = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $reviews->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch::Protection::PullRequestReview>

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
