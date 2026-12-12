#!perl

=encoding utf8

=head1 NAME

comparison.t - test Ghojo::Type::Repository::Comparison

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Comparison>, which holds
the comparison of two commits.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Comparison';

my %comparison = (
	url               => 'https://api.github.com/repos/octocat/Hello-World/compare/master...topic',
	html_url          => 'https://github.com/octocat/Hello-World/compare/master...topic',
	permalink_url     => 'https://github.com/octocat/Hello-World/compare/octocat:bbcd538c8e72b8c175046e27cc8f907076331401...octocat:0328041d1152db8ae77652d1618a02e57f745f17',
	diff_url          => 'https://github.com/octocat/Hello-World/compare/master...topic.diff',
	patch_url         => 'https://github.com/octocat/Hello-World/compare/master...topic.patch',
	base_commit       => { sha => 'bbcd538c8e72b8c175046e27cc8f907076331401' },
	merge_base_commit => { sha => '7638417db6d59f3c431d3e1f261cc637155684cd' },
	status            => 'ahead',
	ahead_by          => 1,
	behind_by         => 0,
	total_commits     => 1,
	commits           => [ { sha => '0328041d1152db8ae77652d1618a02e57f745f17' } ],
	files             => [ {
		sha          => 'bbcd538c8e72b8c175046e27cc8f907076331401',
		filename     => 'file1.txt',
		status       => 'added',
		additions    => 103,
		deletions    => 21,
		changes      => 124,
		blob_url     => 'https://github.com/octocat/Hello-World/blob/6dcb09b5b57875f334f61aebed695e2e4193db5e/file1.txt',
		raw_url      => 'https://github.com/octocat/Hello-World/raw/6dcb09b5b57875f334f61aebed695e2e4193db5e/file1.txt',
		contents_url => 'https://api.github.com/repos/octocat/Hello-World/contents/file1.txt?ref=6dcb09b5b57875f334f61aebed695e2e4193db5e',
		} ],
	);

my @fields = qw(
	ahead_by
	base_commit
	behind_by
	commits
	diff_url
	files
	html_url
	merge_base_commit
	patch_url
	permalink_url
	status
	total_commits
	url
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

The object keeps every field it is given, does not need C<files>, and
does not change the hash it is given.

=cut

subtest 'new' => sub {
	my $comparison = $class->new( { %comparison } );
	isa_ok $comparison, $class;
	is_deeply [ sort keys $comparison->%* ], [ @fields ], 'keeps every field';
	is ref $comparison{base_commit}, 'HASH', 'given base_commit is still a plain hash';

	my %no_files = %comparison;
	delete $no_files{files};
	my $no_files = $class->new( { %no_files } );
	isa_ok $no_files, $class, 'without files';
	ok ! defined $no_files->files, 'files is undef';
	};

=item * required fields

With no argument, or without C<merge_base_commit>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key </, 'warning names a key';

	@warnings = ();
	my %missing = %comparison;
	delete $missing{merge_base_commit};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing merge_base_commit returns nothing';
	is scalar @warnings, 1, 'missing merge_base_commit warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	like $warnings[0], qr/missing required key <merge_base_commit>/, 'warning names merge_base_commit';
	};

=item * fields

Each field is a method that returns its value, and the commits and
files are objects.

=cut

subtest 'fields' => sub {
	my $comparison = $class->new( { %comparison } );
	is $comparison->url, 'https://api.github.com/repos/octocat/Hello-World/compare/master...topic', 'url';
	is $comparison->html_url, 'https://github.com/octocat/Hello-World/compare/master...topic', 'html_url';
	is $comparison->permalink_url, 'https://github.com/octocat/Hello-World/compare/octocat:bbcd538c8e72b8c175046e27cc8f907076331401...octocat:0328041d1152db8ae77652d1618a02e57f745f17', 'permalink_url';
	is $comparison->diff_url, 'https://github.com/octocat/Hello-World/compare/master...topic.diff', 'diff_url';
	is $comparison->patch_url, 'https://github.com/octocat/Hello-World/compare/master...topic.patch', 'patch_url';
	is $comparison->status, 'ahead', 'status';
	is $comparison->ahead_by, 1, 'ahead_by';
	is $comparison->behind_by, 0, 'behind_by';
	is $comparison->total_commits, 1, 'total_commits';

	isa_ok $comparison->base_commit, 'Ghojo::Type::Repository::Commit';
	is $comparison->base_commit->sha, 'bbcd538c8e72b8c175046e27cc8f907076331401', 'base_commit sha';
	isa_ok $comparison->merge_base_commit, 'Ghojo::Type::Repository::Commit';
	is $comparison->merge_base_commit->sha, '7638417db6d59f3c431d3e1f261cc637155684cd', 'merge_base_commit sha';

	is scalar $comparison->commits->@*, 1, 'one commit';
	isa_ok $comparison->commits->[0], 'Ghojo::Type::Repository::Commit';
	is $comparison->commits->[0]->sha, '0328041d1152db8ae77652d1618a02e57f745f17', 'commit sha';

	is scalar $comparison->files->@*, 1, 'one file';
	isa_ok $comparison->files->[0], 'Ghojo::Type::Repository::Commit::File';
	is $comparison->files->[0]->filename, 'file1.txt', 'file filename';
	};

=item * unknown keys

A key that is not a comparison field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comparison = $class->new( { %comparison, bogus => 1 } );
	is_deeply [ sort keys $comparison->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Comparison>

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
