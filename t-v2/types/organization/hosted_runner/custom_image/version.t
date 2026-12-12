#!perl

=encoding utf8

=head1 NAME

version.t - test Ghojo::Type::Organization::HostedRunner::CustomImage::Version

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Organization::HostedRunner::CustomImage::Version>, which
holds a version of an organization's own image for GitHub-hosted
runners.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::HostedRunner::CustomImage::Version';

my %required = (
	version       => '1.0.0',
	state         => 'Ready',
	size_gb       => 75,
	created_on    => '2024-11-08T20:39:01Z',
	state_details => 'None',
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $version = $class->new( { %required } );
	isa_ok $version, $class;
	is_deeply [ sort keys $version->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<created_on> is a
L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $version = $class->new( { %required } );
	is $version->version, '1.0.0', 'version';
	is $version->state, 'Ready', 'state';
	is $version->size_gb, 75, 'size_gb';
	is $version->state_details, 'None', 'state_details';

	isa_ok $version->created_on, 'Ghojo::Type::Value::DateTime', 'created_on';
	is $version->created_on->moment, '2024-11-08T20:39:01Z', 'created_on keeps the moment';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $version = $class->new( \%hash );
		ok ! defined $version, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an image version field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $version = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $version->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::HostedRunner::CustomImage::Version>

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
