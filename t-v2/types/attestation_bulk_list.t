#!perl

=encoding utf8

=head1 NAME

attestation_bulk_list.t - test Ghojo::Type::Attestation::BulkList

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Attestation::BulkList>, which holds
one page of the attestations for a list of subject digests.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Attestation::BulkList';

my %list = (
	attestations_subject_digests => {
		'sha256:abc123' => [
			{ repository_id => 1296269, bundle_url => 'https://example.com/bundle' },
			],
		'sha256:def456' => undef,
		},
	page_info => {
		has_next     => true,
		has_previous => false,
		next         => 'Y3Vyc29yOnYyOpK5',
		},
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
	my $bulk = $class->new( { %list } );
	isa_ok $bulk, $class;
	is_deeply [ sort keys $bulk->%* ], [ sort keys %list ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $bulk = $class->new( { %list } );

	my $digests = $bulk->attestations_subject_digests;
	is_deeply [ sort keys $digests->%* ], [ 'sha256:abc123', 'sha256:def456' ], 'attestations_subject_digests keys';
	is $digests->{'sha256:abc123'}[0]{repository_id}, 1296269, 'bundle repository_id';
	is $digests->{'sha256:abc123'}[0]{bundle_url}, 'https://example.com/bundle', 'bundle bundle_url';
	ok ! defined $digests->{'sha256:def456'}, 'a digest with no bundles is undef';

	my $page = $bulk->page_info;
	ok $page->{has_next}, 'page_info has_next';
	ok ! $page->{has_previous}, 'page_info has_previous';
	is $page->{next}, 'Y3Vyc29yOnYyOpK5', 'page_info next';
	};

=item * unknown keys

A key that is not a bulk attestation list field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $bulk = $class->new( { page_info => {}, bogus => 1 } );
	is_deeply [ keys $bulk->%* ], [ 'page_info' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Attestation::BulkList>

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
