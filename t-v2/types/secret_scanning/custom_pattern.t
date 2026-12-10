#!perl

=encoding utf8

=head1 NAME

custom_pattern.t - test Ghojo::Type::SecretScanning::CustomPattern

=head1 DESCRIPTION

These tests check L<Ghojo::Type::SecretScanning::CustomPattern>, which
holds a secret scanning custom pattern.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::SecretScanning::CustomPattern';

my %required = (
	id                      => 1,
	name                    => 'Example Custom Pattern',
	pattern                 => 'updated_secret_[0-9A-Z]{16}',
	slug                    => 'example_custom_pattern',
	state                   => 'published',
	push_protection_enabled => true,
	);

my %full = (
	%required,
	start_delimiter        => '[^0-9A-Za-z]',
	end_delimiter          => '[^0-9A-Za-z]',
	must_match             => [ 'updated_secret_[0-9]{2}*' ],
	must_not_match         => [ 'updated_secret_1234567890ABCDEF' ],
	custom_pattern_version => '0ujsswThIGTUYm2K8FjOOfXtY1K',
	created_at             => '2024-01-15T10:30:00Z',
	updated_at             => '2024-06-01T12:00:00Z',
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
		my $pattern = $class->new( { $hash->%* } );
		isa_ok $pattern, $class, $name;
		is_deeply [ sort keys $pattern->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $pattern = $class->new( { %full } );
	is $pattern->id, 1, 'id';
	is $pattern->name, 'Example Custom Pattern', 'name';
	is $pattern->pattern, 'updated_secret_[0-9A-Z]{16}', 'pattern';
	is $pattern->slug, 'example_custom_pattern', 'slug';
	is $pattern->state, 'published', 'state';
	ok $pattern->push_protection_enabled, 'push_protection_enabled';
	is $pattern->start_delimiter, '[^0-9A-Za-z]', 'start_delimiter';
	is $pattern->end_delimiter, '[^0-9A-Za-z]', 'end_delimiter';
	is $pattern->custom_pattern_version, '0ujsswThIGTUYm2K8FjOOfXtY1K', 'custom_pattern_version';

	is_deeply $pattern->must_match, [ 'updated_secret_[0-9]{2}*' ], 'must_match';
	is_deeply $pattern->must_not_match, [ 'updated_secret_1234567890ABCDEF' ], 'must_not_match';

	isa_ok $pattern->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $pattern->created_at->moment, '2024-01-15T10:30:00Z', 'created_at keeps the moment';
	isa_ok $pattern->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $pattern->updated_at->moment, '2024-06-01T12:00:00Z', 'updated_at keeps the moment';

	my $bare = $class->new( {
		%required,
		start_delimiter        => undef,
		end_delimiter          => undef,
		must_match             => undef,
		must_not_match         => undef,
		custom_pattern_version => undef,
		} );
	isa_ok $bare, $class, 'with undefined nullable fields';
	ok ! defined $bare->start_delimiter, 'undefined start_delimiter stays undefined';
	ok ! defined $bare->must_match, 'undefined must_match stays undefined';
	ok ! defined $bare->custom_pattern_version, 'undefined custom_pattern_version stays undefined';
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
		my $pattern = $class->new( \%hash );
		ok ! defined $pattern, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a custom pattern field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pattern = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $pattern->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::SecretScanning::CustomPattern>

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
