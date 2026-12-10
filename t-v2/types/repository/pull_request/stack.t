#!perl

=encoding utf8

=head1 NAME

stack.t - test Ghojo::Type::Repository::PullRequest::Stack

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest::Stack>,
which holds a stack of pull requests.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::Stack';

my %repo = (
	id   => 1296269,
	url  => 'https://api.github.com/repos/octocat/hello-world',
	name => 'hello-world',
	);

my %bottom = (
	id        => 100001,
	node_id   => 'PR_kwDOABCDEF4AAAAA',
	title     => 'Add user model',
	state     => 'open',
	merged_at => undef,
	draft     => false,
	html_url  => 'https://github.com/octocat/hello-world/pull/101',
	user      => { login => 'octocat', id => 1 },
	number    => 101,
	url       => 'https://api.github.com/repos/octocat/hello-world/pulls/101',
	head      => { ref => 'user-model', sha => 'aaa1111aaa1111aaa1111aaa1111aaa1111aaa11', repo => { %repo } },
	base      => { ref => 'main', sha => '6dcb09b5b57875f334f61aebed695e2e4193db5e', repo => { %repo } },
	);

my %top = (
	%bottom,
	id       => 100002,
	node_id  => 'PR_kwDOABCDEF4AAAAB',
	title    => 'Add user API',
	draft    => true,
	html_url => 'https://github.com/octocat/hello-world/pull/102',
	number   => 102,
	url      => 'https://api.github.com/repos/octocat/hello-world/pulls/102',
	head     => { ref => 'user-api', sha => 'bbb2222bbb2222bbb2222bbb2222bbb2222bbb22', repo => { %repo } },
	base     => { ref => 'user-model', sha => 'aaa1111aaa1111aaa1111aaa1111aaa1111aaa11', repo => { %repo } },
	);

my %required = (
	id            => 9876543,
	number        => 42,
	node_id       => 'S_kwDOABCDEF4AAAAA',
	url           => 'https://api.github.com/repos/octocat/hello-world/stacks/42',
	base          => { ref => 'main' },
	open          => true,
	created_at    => '2026-04-15T10:00:00Z',
	pull_requests => [ { %bottom }, { %top } ],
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

The object keeps every field it is given. Every field is required.

=cut

subtest 'new' => sub {
	my $stack = $class->new( { %required } );
	isa_ok $stack, $class;
	is_deeply [ sort keys $stack->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, C<created_at> is a
L<Ghojo::Type::Value::DateTime>, and each of C<pull_requests> is a
L<Ghojo::Type::Repository::PullRequest>.

=cut

subtest 'fields' => sub {
	my $stack = $class->new( { %required } );
	is $stack->id, 9876543, 'id';
	is $stack->number, 42, 'number';
	is $stack->node_id, 'S_kwDOABCDEF4AAAAA', 'node_id';
	is $stack->url, 'https://api.github.com/repos/octocat/hello-world/stacks/42', 'url';
	is $stack->base->{ref}, 'main', 'base ref';
	ok $stack->open, 'open';

	isa_ok $stack->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $stack->created_at->moment, '2026-04-15T10:00:00Z', 'created_at keeps the moment';

	is scalar $stack->pull_requests->@*, 2, 'two pull requests';
	my( $bottom, $top ) = $stack->pull_requests->@*;
	isa_ok $bottom, 'Ghojo::Type::Repository::PullRequest', 'bottom pull request';
	isa_ok $top, 'Ghojo::Type::Repository::PullRequest', 'top pull request';
	is $bottom->number, 101, 'bottom number';
	is $bottom->title, 'Add user model', 'bottom title';
	is $bottom->state, 'open', 'bottom state';
	ok ! $bottom->draft, 'bottom is not a draft';
	ok ! defined $bottom->merged_at, 'bottom merged_at stays undefined';
	isa_ok $bottom->user, 'Ghojo::Type::User', 'bottom user';
	is $bottom->user->login, 'octocat', 'bottom user login';
	is $bottom->head->{ref}, 'user-model', 'bottom head ref';
	isa_ok $bottom->head->{repo}, 'Ghojo::Type::Repository', 'bottom head repo';
	is $top->number, 102, 'top number';
	ok $top->draft, 'top is a draft';
	is $top->base->{ref}, 'user-model', 'top base ref';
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
		my $stack = $class->new( \%hash );
		ok ! defined $stack, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a stack field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $stack = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $stack->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::Stack>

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
