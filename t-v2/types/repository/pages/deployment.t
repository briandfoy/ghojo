#!perl

=encoding utf8

=head1 NAME

deployment.t - test Ghojo::Type::Repository::Pages::Deployment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Pages::Deployment>,
which holds a GitHub Pages deployment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Pages::Deployment';

my %required = (
	id         => '4fd754f7e594640989b406850d0bc8f06a121251',
	status_url => 'https://api.github.com/repos/github/developer.github.com/pages/deployments/4fd754f7e594640989b406850d0bc8f06a121251/status',
	page_url   => 'developer.github.com',
	);

my %full = (
	%required,
	preview_url => 'monalisa-1231a2312sa32-23sda74.drafts.github.io',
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $deployment = $class->new( { $hash->%* } );
		isa_ok $deployment, $class, $name;
		is_deeply [ sort keys $deployment->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and an integer C<id>
works as well as a string one.

=cut

subtest 'fields' => sub {
	my $deployment = $class->new( { %full } );
	is $deployment->id, '4fd754f7e594640989b406850d0bc8f06a121251', 'id';
	is $deployment->status_url, 'https://api.github.com/repos/github/developer.github.com/pages/deployments/4fd754f7e594640989b406850d0bc8f06a121251/status', 'status_url';
	is $deployment->page_url, 'developer.github.com', 'page_url';
	is $deployment->preview_url, 'monalisa-1231a2312sa32-23sda74.drafts.github.io', 'preview_url';

	my $numeric = $class->new( { %required, id => 137 } );
	is $numeric->id, 137, 'integer id';

	my $no_preview = $class->new( { %required } );
	ok ! defined $no_preview->preview_url, 'preview_url not sent is undefined';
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
		my $deployment = $class->new( \%hash );
		ok ! defined $deployment, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a Pages deployment field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $deployment = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $deployment->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Pages::Deployment>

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
