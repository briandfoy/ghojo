#!perl

=encoding utf8

=head1 NAME

submodule.t - test Ghojo::Type::Repository::Content::Submodule

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Content::Submodule>, a git
submodule in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Content::Submodule';

my %submodule = (
	type              => 'submodule',
	submodule_git_url => 'git://github.com/jquery/qunit.git',
	size              => 0,
	name              => 'qunit',
	path              => 'test/qunit',
	sha               => '6ca3721222109997540bd6d9ccd396902e0ad2f9',
	url               => 'https://api.github.com/repos/jquery/jquery/contents/test/qunit?ref=master',
	git_url           => 'https://api.github.com/repos/jquery/qunit/git/trees/6ca3721222109997540bd6d9ccd396902e0ad2f9',
	html_url          => 'https://github.com/jquery/qunit/tree/6ca3721222109997540bd6d9ccd396902e0ad2f9',
	download_url      => undef,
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

The object keeps every submodule field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $submodule = $class->new( { %submodule } );
	isa_ok $submodule, $class;
	is_deeply [ sort keys $submodule->%* ], [ sort keys %submodule ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $submodule = $class->new( { %submodule } );
	foreach my $field ( sort keys %submodule ) {
		is $submodule->$field(), $submodule{$field}, "$field";
		}
	};

=item * unknown keys

A key that is not a submodule field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $submodule = $class->new( { name => 'qunit', target => 'elsewhere' } );
	is_deeply [ keys $submodule->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <target>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Content::Submodule>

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
