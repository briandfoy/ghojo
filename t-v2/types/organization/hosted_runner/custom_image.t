#!perl

=encoding utf8

=head1 NAME

custom_image.t - test Ghojo::Type::Organization::HostedRunner::CustomImage

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::HostedRunner::CustomImage>,
which holds an organization's own image for GitHub-hosted runners.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::HostedRunner::CustomImage';

my %required = (
	id                  => 1,
	platform            => 'linux-x64',
	name                => 'CustomImage',
	source              => 'custom',
	versions_count      => 4,
	total_versions_size => 200,
	latest_version      => '1.3.0',
	state               => 'Ready',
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
	my $image = $class->new( { %required } );
	isa_ok $image, $class;
	is_deeply [ sort keys $image->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $image = $class->new( { %required } );
	is $image->id, 1, 'id';
	is $image->platform, 'linux-x64', 'platform';
	is $image->name, 'CustomImage', 'name';
	is $image->source, 'custom', 'source';
	is $image->versions_count, 4, 'versions_count';
	is $image->total_versions_size, 200, 'total_versions_size';
	is $image->latest_version, '1.3.0', 'latest_version';
	is $image->state, 'Ready', 'state';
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
		my $image = $class->new( \%hash );
		ok ! defined $image, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a custom image field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $image = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $image->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::HostedRunner::CustomImage>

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
