#!perl

=encoding utf8

=head1 NAME

review.t - test Ghojo::Type::Repository::PullRequest::Review

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest::Review>, which
holds a review of a pull request.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::Review';

my %review = (
	id                         => 80,
	node_id                    => 'MDE3OlB1bGxSZXF1ZXN0UmV2aWV3ODA=',
	user                       => { login => 'octocat', id => 1, type => 'User' },
	body                       => 'Here is the body for the review.',
	state                      => 'APPROVED',
	is_copilot_code_review     => false,
	copilot_code_review_effort => undef,
	html_url                   => 'https://github.com/octocat/Hello-World/pull/12#pullrequestreview-80',
	pull_request_url           => 'https://api.github.com/repos/octocat/Hello-World/pulls/12',
	_links                     => {
		html         => { href => 'https://github.com/octocat/Hello-World/pull/12#pullrequestreview-80' },
		pull_request => { href => 'https://api.github.com/repos/octocat/Hello-World/pulls/12' },
		},
	submitted_at               => '2019-11-17T17:43:43Z',
	commit_id                  => 'ecdd80bb57125d7ba9641ffaa4d7d2c19d3f3091',
	author_association         => 'COLLABORATOR',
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

The object keeps every review field it is given, without warnings, and
has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $review = $class->new( { %review } );
	isa_ok $review, $class;
	is_deeply [ sort keys $review->%* ], [ sort keys %review ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field that holds a plain value is a method that returns it.

=cut

subtest 'fields' => sub {
	my $review = $class->new( { %review } );
	foreach my $field ( sort grep { $_ ne 'user' and $_ ne 'submitted_at' } keys %review ) {
		is_deeply $review->$field(), $review{$field}, "$field";
		}
	};

=item * sub-types

C<user> is a L<Ghojo::Type::User> and C<submitted_at> is a
L<Ghojo::Type::Value::DateTime>, and the hash given to C<new> is not
changed.

=cut

subtest 'sub-types' => sub {
	my %given = %review;
	my $review = $class->new( \%given );

	isa_ok $review->user, 'Ghojo::Type::User', 'user';
	is $review->user->login, 'octocat', 'user keeps its fields';
	isa_ok $review->submitted_at, 'Ghojo::Type::Value::DateTime', 'submitted_at';
	is $review->submitted_at->moment, '2019-11-17T17:43:43Z', 'submitted_at keeps the moment';

	is ref $given{user}, 'HASH', 'given user is still a hash';
	ok ! ref $given{submitted_at}, 'given submitted_at is still a string';
	};

=item * pending

A pending review has no C<submitted_at>, and a review whose author is
gone has an undefined C<user>.

=cut

subtest 'pending' => sub {
	my %pending = %review;
	delete $pending{submitted_at};
	my $review = $class->new( { %pending, state => 'PENDING', user => undef } );
	is $review->state, 'PENDING', 'state is PENDING';
	ok ! exists $review->{submitted_at}, 'no submitted_at';
	ok ! defined $review->user, 'undef user stays undef';
	};

=item * unknown keys

A key that is not a review field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $review = $class->new( { id => 80, bogus => 1 } );
	is_deeply [ keys $review->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::Review>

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
