#!perl

=encoding utf8

=head1 NAME

symlink.t - test Ghojo::Type::Repository::Content::Symlink

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content::Symlink>, a
symbolic link in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content::Symlink';

my %symlink = (
	type         => 'symlink',
	target       => '/path/to/symlink/target',
	size         => 23,
	name         => 'some-symlink',
	path         => 'bin/some-symlink',
	sha          => '452a98979c88e093d682cab404a3ec82babebb48',
	url          => 'https://api.github.com/repos/octokit/octokit.rb/contents/bin/some-symlink',
	git_url      => 'https://api.github.com/repos/octokit/octokit.rb/git/blobs/452a98979c88e093d682cab404a3ec82babebb48',
	html_url     => 'https://github.com/octokit/octokit.rb/blob/master/bin/some-symlink',
	download_url => 'https://raw.githubusercontent.com/octokit/octokit.rb/master/bin/some-symlink',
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

The object keeps every symlink field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $symlink = $class->new( { %symlink } );
	isa_ok $symlink, $class;
	is_deeply [ sort keys $symlink->%* ], [ sort keys %symlink ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $symlink = $class->new( { %symlink } );
	foreach my $field ( sort keys %symlink ) {
		is $symlink->$field(), $symlink{$field}, "$field";
		}
	};

=item * unknown keys

A key that is not a symlink field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $symlink = $class->new( { name => 'some-symlink', content => 'abc' } );
	is_deeply [ keys $symlink->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <content>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content::Symlink>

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
