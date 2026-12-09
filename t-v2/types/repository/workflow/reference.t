#!perl

=encoding utf8

=head1 NAME

reference.t - test Ghojo::Type::Repository::Workflow::Reference

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::Reference>, which
holds a reusable workflow that a workflow run called.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::Reference';

my %by_branch = (
	path => 'octocat/Hello-World/.github/workflows/deploy.yml@main',
	sha  => '86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db',
	ref  => 'refs/heads/main',
	);

my %by_sha = (
	path => 'octo-org/octo-repo/.github/workflows/secure.yml@1595d4b6de6a9e9751fb270a41019ce507d4099e',
	sha  => '1595d4b6de6a9e9751fb270a41019ce507d4099e',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * fields

Each field is a method that returns its value. A reference that names a
commit instead of a branch or tag has no C<ref>.

=cut

subtest 'fields' => sub {
	my $reference = $class->new( { %by_branch } );
	isa_ok( $reference, $class );
	foreach my $field ( sort keys %by_branch ) {
		is( $reference->$field(), $by_branch{$field}, "$field" );
		}

	my $pinned = $class->new( { %by_sha } );
	is( $pinned->sha, $by_sha{sha}, 'pinned sha' );
	ok( ! defined $pinned->ref, 'pinned reference has no ref' );
	};

=item * unknown keys

A key that is not a reference field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $reference = $class->new( { sha => $by_sha{sha}, bogus => 1 } );
	is_deeply( [ keys $reference->%* ], [ 'sha' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::Reference>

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
