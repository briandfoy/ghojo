#!perl

=encoding utf8

=head1 NAME

public_key.t - test Ghojo::Type::Secret::PublicKey

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Secret::PublicKey>, which holds the
public key that encrypts a secret's value.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Secret::PublicKey';

my %public_key = (
	key_id     => '012345678912345678',
	key        => '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234',
	id         => 2,
	url        => 'https://api.github.com/user/keys/2',
	title      => 'ssh-rsa AAAAB3NzaC1yc2EAAA',
	created_at => '2011-01-26T19:01:12Z',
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

The object keeps every public key field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $public_key = $class->new( { %public_key } );
	isa_ok $public_key, $class;
	is_deeply [ sort keys $public_key->%* ], [ sort keys %public_key ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

The plain fields return their values.

=cut

subtest 'fields' => sub {
	my $public_key = $class->new( { %public_key } );
	is $public_key->key_id, '012345678912345678', 'key_id';
	is $public_key->key,    '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234', 'key';
	is $public_key->id,     2, 'id';
	is $public_key->url,    'https://api.github.com/user/keys/2', 'url';
	is $public_key->title,  'ssh-rsa AAAAB3NzaC1yc2EAAA', 'title';
	};

=item * created_at

C<created_at> is a L<Ghojo::Type::Value::DateTime> object that keeps its
moment.

=cut

subtest 'created_at' => sub {
	my $public_key = $class->new( { %public_key } );
	isa_ok $public_key->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $public_key->created_at->moment, '2011-01-26T19:01:12Z', 'keeps the moment';
	};

=item * key and key_id only

A Dependabot or user Codespaces public key, which has only C<key> and
C<key_id>, returns C<undef> for the other fields.

=cut

subtest 'key and key_id only' => sub {
	my $public_key = $class->new( { key_id => '1234567', key => 'hBT5WZEj8ZoOv6TYJsfWq7MxTEQopZO5/IT3ZCVQPzs=' } );
	is $public_key->key_id, '1234567', 'key_id';
	ok ! defined $public_key->id,         'no id';
	ok ! defined $public_key->created_at, 'no created_at';
	};

=item * unknown keys

A key that is not a public key field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $public_key = $class->new( { key_id => '1234567', bogus => 1 } );
	is_deeply [ keys $public_key->%* ], [ 'key_id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Secret::PublicKey>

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
