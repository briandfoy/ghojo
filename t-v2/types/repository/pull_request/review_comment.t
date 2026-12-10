#!perl

=encoding utf8

=head1 NAME

review_comment.t - test Ghojo::Type::Repository::PullRequest::ReviewComment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest::ReviewComment>,
which holds a comment on a line of a pull request's diff.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::ReviewComment';

my $api = 'https://api.github.com/repos/octocat/Hello-World';
my $web = 'https://github.com/octocat/Hello-World';

my %comment = (
	url                          => "$api/pulls/comments/1",
	pull_request_review_id       => 42,
	id                           => 10,
	node_id                      => 'MDI0OlB1bGxSZXF1ZXN0UmV2aWV3Q29tbWVudDEw',
	diff_hunk                    => '@@ -16,33 +16,40 @@ public class Connection : IConnection...',
	path                         => 'file1.txt',
	position                     => 1,
	original_position            => 4,
	commit_id                    => '6dcb09b5b57875f334f61aebed695e2e4193db5e',
	original_commit_id           => '9c48853fa3dc5c1c3d6f1f1cd1f2743e72652840',
	in_reply_to_id               => 8,
	user                         => { login => 'octocat', id => 1, type => 'User' },
	body                         => 'Great stuff!',
	created_at                   => '2011-04-14T16:00:49Z',
	updated_at                   => '2011-04-14T16:00:49Z',
	html_url                     => "$web/pull/1#discussion-diff-1",
	pull_request_url             => "$api/pulls/1",
	author_association           => 'NONE',
	_links                       => {
		self         => { href => "$api/pulls/comments/1" },
		html         => { href => "$web/pull/1#discussion-diff-1" },
		pull_request => { href => "$api/pulls/1" },
		},
	reactions                    => { url => "$api/pulls/comments/1/reactions", total_count => 5, '+1' => 3, heart => 2 },
	start_line                   => 1,
	original_start_line          => 1,
	start_side                   => 'RIGHT',
	line                         => 2,
	original_line                => 2,
	side                         => 'RIGHT',
	subject_type                 => 'line',
	is_copilot_code_review       => false,
	copilot_code_review_severity => undef,
	copilot_code_review_sources  => [],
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

The object keeps every review comment field it is given, without
warnings, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comment = $class->new( { %comment } );
	isa_ok $comment, $class;
	is_deeply [ sort keys $comment->%* ], [ sort keys %comment ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field that holds a plain value is a method that returns it.

=cut

subtest 'fields' => sub {
	my $comment = $class->new( { %comment } );
	my %typed = map { $_ => 1 } qw(created_at reactions updated_at user);
	foreach my $field ( sort grep { ! $typed{$_} } keys %comment ) {
		is_deeply $comment->$field(), $comment{$field}, "$field";
		}
	};

=item * sub-types

C<user> is a L<Ghojo::Type::User>, C<reactions> is a
L<Ghojo::Type::ReactionRollup>, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and the hash given to C<new> is
not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %comment;
	my $comment = $class->new( \%given );

	isa_ok $comment->user, 'Ghojo::Type::User', 'user';
	is $comment->user->login, 'octocat', 'user keeps its fields';
	isa_ok $comment->reactions, 'Ghojo::Type::ReactionRollup', 'reactions';
	is $comment->reactions->total_count, 5, 'reactions keeps its fields';
	isa_ok $comment->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $comment->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $comment->created_at->moment, '2011-04-14T16:00:49Z', 'created_at keeps the moment';

	is ref $given{user},      'HASH', 'given user is still a hash';
	is ref $given{reactions}, 'HASH', 'given reactions is still a hash';
	};

=item * undefined fields

A field that is C<undef> stays C<undef>.

=cut

subtest 'undefined fields' => sub {
	my $comment = $class->new( { %comment, user => undef, reactions => undef, position => undef, start_line => undef } );
	ok ! defined $comment->user,       'undef user stays undef';
	ok ! defined $comment->reactions,  'undef reactions stays undef';
	ok ! defined $comment->position,   'undef position stays undef';
	ok ! defined $comment->start_line, 'undef start_line stays undef';
	};

=item * unknown keys

A key that is not a review comment field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comment = $class->new( { id => 10, bogus => 1 } );
	is_deeply [ keys $comment->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::ReviewComment>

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
