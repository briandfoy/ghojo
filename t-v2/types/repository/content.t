#!perl

=encoding utf8

=head1 NAME

content.t - test Ghojo::Type::Repository::Content

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content>, which holds an
item at a path in a repository and picks the subclass for the item's
C<type>.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content';

my %item = (
	name         => 'README.md',
	path         => 'README.md',
	sha          => '3d21ec53a331a6f037a91c368710b99387d012c1',
	size         => 5362,
	url          => 'https://api.github.com/repos/octocat/Hello-World/contents/README.md',
	git_url      => 'https://api.github.com/repos/octocat/Hello-World/git/blobs/3d21ec53a331a6f037a91c368710b99387d012c1',
	html_url     => 'https://github.com/octocat/Hello-World/blob/master/README.md',
	download_url => 'https://raw.githubusercontent.com/octocat/Hello-World/master/README.md',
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

=item * subclasses

Each C<type> gives an object of its subclass, which keeps the fields.

=cut

subtest 'subclasses' => sub {
	my %subclasses = (
		dir       => "${class}::Directory",
		file      => "${class}::File",
		submodule => "${class}::Submodule",
		symlink   => "${class}::Symlink",
		);

	foreach my $type ( sort keys %subclasses ) {
		my $content = $class->new( { %item, type => $type } );
		isa_ok $content, $subclasses{$type}, $type;
		isa_ok $content, $class, $type;
		is $content->type, $type, "$type keeps its type";
		is $content->path, 'README.md', "$type keeps its path";
		}
	};

=item * no subclass

An item with no C<type>, or one that has no subclass, stays in this
class, and so does an empty one.

=cut

subtest 'no subclass' => sub {
	my $untyped = $class->new( { %item } );
	is ref $untyped, $class, 'no type';
	is $untyped->name, 'README.md', 'keeps its name';

	my $other = $class->new( { %item, type => 'other' } );
	is ref $other, $class, 'unknown type';

	my $empty = $class->new;
	is ref $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * unknown keys

A subclass leaves out a key that its kind doesn't have, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $symlink = $class->new( { type => 'symlink', submodule_git_url => 'git://example.com/x.git' } );
	is_deeply [ keys $symlink->%* ], [ 'type' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <submodule_git_url>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content>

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
