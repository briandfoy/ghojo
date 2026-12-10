#!perl

=encoding utf8

=head1 NAME

file_commit.t - test Ghojo::Type::Repository::Content::FileCommit

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content::FileCommit>, what
GitHub sends after it creates, changes, or deletes a file.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content::FileCommit';

my %content = (
	type => 'file',
	name => 'hello.txt',
	path => 'notes/hello.txt',
	sha  => '95b966ae1c166bd92f8ae7d1c313e738c731dfc3',
	size => 9,
	);

my %commit = (
	sha     => '7638417db6d59f3c431d3e1f261cc637155684cd',
	node_id => 'MDY6Q29tbWl0NzYzODQxN2RiNmQ1OWYzYzQzMWQzZTFmMjYxY2M2MzcxNTU2ODRjZA==',
	message => 'my commit message',
	author  => { date => '2014-11-07T22:01:45Z', name => 'Monalisa Octocat', email => 'octocat@github.com' },
	tree    => { sha => '691272480426f78a0138979dd3ce63b77f706feb', url => 'https://api.github.com/repos/octocat/Hello-World/git/trees/691272480426f78a0138979dd3ce63b77f706feb' },
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps both fields, and has no fields when it is given
nothing.

=cut

subtest 'new' => sub {
	my $file_commit = $class->new( { content => { %content }, commit => { %commit } } );
	isa_ok $file_commit, $class;
	is_deeply [ sort keys $file_commit->%* ], [ qw(commit content) ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * content

C<content> is a L<Ghojo::Type::Repository::Content::File>, and an
undefined one, as after a delete, stays undefined.

=cut

subtest 'content' => sub {
	my $file_commit = $class->new( { content => { %content }, commit => { %commit } } );
	isa_ok $file_commit->content, 'Ghojo::Type::Repository::Content::File', 'content';
	is $file_commit->content->path, 'notes/hello.txt', 'content path';
	is $file_commit->content->sha, '95b966ae1c166bd92f8ae7d1c313e738c731dfc3', 'content sha';

	my $deleted = $class->new( { content => undef, commit => { %commit } } );
	ok ! defined $deleted->content, 'undefined content stays undefined';
	};

=item * commit

C<commit> is a L<Ghojo::Type::Repository::Commit>.

=cut

subtest 'commit' => sub {
	my $file_commit = $class->new( { content => { %content }, commit => { %commit } } );
	isa_ok $file_commit->commit, 'Ghojo::Type::Repository::Commit', 'commit';
	is $file_commit->commit->sha, '7638417db6d59f3c431d3e1f261cc637155684cd', 'commit sha';
	is $file_commit->commit->message, 'my commit message', 'commit message';
	};

=item * unknown keys

A key that is not a file commit field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $file_commit = $class->new( { commit => { %commit }, bogus => 1 } );
	is_deeply [ keys $file_commit->%* ], [ 'commit' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content::FileCommit>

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
