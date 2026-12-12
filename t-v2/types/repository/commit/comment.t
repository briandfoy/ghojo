#!perl

=encoding utf8

=head1 NAME

comment.t - test Ghojo::Type::Repository::Commit::Comment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Commit::Comment>, which
holds a comment on a commit.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Commit::Comment';

my %comment = (
	html_url           => 'https://github.com/octocat/Hello-World/commit/6dcb09b5b57875f334f61aebed695e2e4193db5e#commitcomment-1',
	url                => 'https://api.github.com/repos/octocat/Hello-World/comments/1',
	id                 => 1,
	node_id            => 'MDEzOkNvbW1pdENvbW1lbnQx',
	body               => 'Great stuff',
	path               => 'file1.txt',
	position           => 4,
	line               => 14,
	commit_id          => '6dcb09b5b57875f334f61aebed695e2e4193db5e',
	user               => { login => 'octocat', id => 1 },
	created_at         => '2011-04-14T16:00:49Z',
	updated_at         => '2011-04-14T16:00:49Z',
	author_association => 'COLLABORATOR',
	reactions          => {
		url         => 'https://api.github.com/repos/octocat/Hello-World/comments/1/reactions',
		total_count => 5,
		'+1'        => 3,
		'-1'        => 0,
		laugh       => 0,
		confused    => 0,
		heart       => 2,
		hooray      => 0,
		eyes        => 0,
		rocket      => 0,
		},
	);

my @fields = qw(
	author_association
	body
	commit_id
	created_at
	html_url
	id
	line
	node_id
	path
	position
	reactions
	updated_at
	url
	user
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

The object keeps every field it is given, and a comment on the whole
commit may have C<undef> for C<path>, C<position>, and C<line>.

=cut

subtest 'new' => sub {
	my $comment = $class->new( { %comment } );
	isa_ok $comment, $class;
	is_deeply [ sort keys $comment->%* ], [ @fields ], 'keeps every field';

	my %whole = %comment;
	delete $whole{reactions};
	@whole{ qw(path position line) } = ( undef, undef, undef );
	my $whole = $class->new( { %whole } );
	isa_ok $whole, $class, 'comment on the whole commit';
	is scalar keys $whole->%*, 13, 'keeps the undef fields';
	};

=item * required fields

With no argument, or without C<commit_id>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key </, 'warning names a key';

	@warnings = ();
	my %missing = %comment;
	delete $missing{commit_id};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing commit_id returns nothing';
	is scalar @warnings, 1, 'missing commit_id warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	like $warnings[0], qr/missing required key <commit_id>/, 'warning names commit_id';
	};

=item * fields

Each field is a method that returns its value, and C<user>,
C<reactions>, and the timestamps are objects.

=cut

subtest 'fields' => sub {
	my $comment = $class->new( { %comment } );
	is $comment->html_url, 'https://github.com/octocat/Hello-World/commit/6dcb09b5b57875f334f61aebed695e2e4193db5e#commitcomment-1', 'html_url';
	is $comment->url, 'https://api.github.com/repos/octocat/Hello-World/comments/1', 'url';
	is $comment->id, 1, 'id';
	is $comment->node_id, 'MDEzOkNvbW1pdENvbW1lbnQx', 'node_id';
	is $comment->body, 'Great stuff', 'body';
	is $comment->path, 'file1.txt', 'path';
	is $comment->position, 4, 'position';
	is $comment->line, 14, 'line';
	is $comment->commit_id, '6dcb09b5b57875f334f61aebed695e2e4193db5e', 'commit_id';
	is $comment->author_association, 'COLLABORATOR', 'author_association';

	isa_ok $comment->user, 'Ghojo::Type::User';
	is $comment->user->login, 'octocat', 'user login';

	isa_ok $comment->reactions, 'Ghojo::Type::ReactionRollup';
	is $comment->reactions->total_count, 5, 'reactions total_count';

	isa_ok $comment->created_at, 'Ghojo::Type::Value::DateTime';
	isa_ok $comment->updated_at, 'Ghojo::Type::Value::DateTime';

	my $ghost = $class->new( { %comment, user => undef } );
	ok ! defined $ghost->user, 'undef user stays undef';
	};

=item * unknown keys

A key that is not a commit comment field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comment = $class->new( { %comment, bogus => 1 } );
	is_deeply [ sort keys $comment->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Commit::Comment>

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
