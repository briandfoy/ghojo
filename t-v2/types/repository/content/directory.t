#!perl

=encoding utf8

=head1 NAME

directory.t - test Ghojo::Type::Repository::Content::Directory

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content::Directory>, a
directory in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content::Directory';

my %directory = (
	type         => 'dir',
	size         => 0,
	name         => 'lib',
	path         => 'lib',
	sha          => 'a84d88e7554fc1fa21bcbc4efae3c782a70d2b9d',
	url          => 'https://api.github.com/repos/octocat/Hello-World/contents/lib',
	git_url      => 'https://api.github.com/repos/octocat/Hello-World/git/trees/a84d88e7554fc1fa21bcbc4efae3c782a70d2b9d',
	html_url     => 'https://github.com/octocat/Hello-World/tree/master/lib',
	download_url => undef,
	);

my @entries = (
	{ type => 'file',      name => 'Ghojo.pm', path => 'lib/Ghojo.pm' },
	{ type => 'dir',       name => 'Ghojo',    path => 'lib/Ghojo'    },
	{ type => 'symlink',   name => 'latest',   path => 'lib/latest'   },
	{ type => 'submodule', name => 'vendor',   path => 'lib/vendor'   },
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

The object keeps every directory field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $directory = $class->new( { %directory } );
	isa_ok $directory, $class;
	is_deeply [ sort keys $directory->%* ], [ sort keys %directory ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $directory = $class->new( { %directory } );
	foreach my $field ( sort keys %directory ) {
		is $directory->$field(), $directory{$field}, "$field";
		}
	};

=item * entries

Each item in C<entries> is an object of the subclass for its C<type>.

=cut

subtest 'entries' => sub {
	my $directory = $class->new( { %directory, entries => [ map { +{ $_->%* } } @entries ] } );
	is scalar $directory->entries->@*, 4, 'has four entries';

	my @classes = map { ref } $directory->entries->@*;
	is_deeply \@classes,
		[ map { "Ghojo::Type::Repository::Content::$_" } qw(File Directory Symlink Submodule) ],
		'each entry has its subclass';
	is $directory->entries->[0]->path, 'lib/Ghojo.pm', 'an entry keeps its path';
	};

=item * unknown keys

A key that is not a directory field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $directory = $class->new( { name => 'lib', target => 'elsewhere' } );
	is_deeply [ keys $directory->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <target>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content::Directory>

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
