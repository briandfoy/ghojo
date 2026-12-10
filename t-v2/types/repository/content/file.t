#!perl

=encoding utf8

=head1 NAME

file.t - test Ghojo::Type::Repository::Content::File

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content::File>, a file in
a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content::File';

my %file = (
	type         => 'file',
	encoding     => 'base64',
	size         => 5362,
	name         => 'README.md',
	path         => 'README.md',
	content      => "SGVsbG8gV29ybGQK\n",
	sha          => '3d21ec53a331a6f037a91c368710b99387d012c1',
	url          => 'https://api.github.com/repos/octocat/Hello-World/contents/README.md',
	git_url      => 'https://api.github.com/repos/octocat/Hello-World/git/blobs/3d21ec53a331a6f037a91c368710b99387d012c1',
	html_url     => 'https://github.com/octocat/Hello-World/blob/master/README.md',
	download_url => 'https://raw.githubusercontent.com/octocat/Hello-World/master/README.md',
	_links       => {
		git  => 'https://api.github.com/repos/octocat/Hello-World/git/blobs/3d21ec53a331a6f037a91c368710b99387d012c1',
		self => 'https://api.github.com/repos/octocat/Hello-World/contents/README.md',
		html => 'https://github.com/octocat/Hello-World/blob/master/README.md',
		},
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Repository::Content>,
L<Ghojo::Type::Base>, and L<Hash::AsObject>, and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Repository::Content';
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every file field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my $file = $class->new( { %file } );
	isa_ok $file, $class;
	is_deeply [ sort keys $file->%* ], [ sort keys %file ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $file = $class->new( { %file } );
	foreach my $field ( sort keys %file ) {
		is_deeply $file->$field(), $file{$field}, "$field";
		}
	};

=item * unknown keys

A key that is not a file field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $file = $class->new( { name => 'README.md', entries => [] } );
	is_deeply [ keys $file->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <entries>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content::File>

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
