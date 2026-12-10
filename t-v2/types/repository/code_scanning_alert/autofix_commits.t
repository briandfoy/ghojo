#!perl

=encoding utf8

=head1 NAME

autofix_commits.t - test Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits>, which
holds the commit GitHub made for a code scanning autofix.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits';

my %full = (
	target_ref => 'refs/heads/main',
	sha        => '178f4f6090b3fccad4a65b3e83d076a622d59652',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $commit = $class->new( { %full } );
	isa_ok $commit, $class;
	is_deeply [ sort keys $commit->%* ], [ sort keys %full ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $commit = $class->new( { %full } );
	is $commit->target_ref, 'refs/heads/main', 'target_ref';
	is $commit->sha, '178f4f6090b3fccad4a65b3e83d076a622d59652', 'sha';
	};

=item * unknown keys

A key that is not an autofix commit field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $commit = $class->new( { sha => '178f4f6090b3fccad4a65b3e83d076a622d59652', bogus => 1 } );
	is_deeply [ keys $commit->%* ], [ 'sha' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits>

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
