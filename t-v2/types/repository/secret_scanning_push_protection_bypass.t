#!perl

=encoding utf8

=head1 NAME

secret_scanning_push_protection_bypass.t - test Ghojo::Type::Repository::SecretScanningPushProtectionBypass

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::SecretScanningPushProtectionBypass>, which
holds a bypass of secret scanning push protection.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::SecretScanningPushProtectionBypass';

my %full = (
	reason     => 'will_fix_later',
	expire_at  => '2020-11-06T18:18:30Z',
	token_type => 'mailchimp_api_key',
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
	my $bypass = $class->new( { %full } );
	isa_ok $bypass, $class;
	is_deeply [ sort keys $bypass->%* ], [ sort keys %full ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, C<expire_at> is a
L<Ghojo::Type::Value::DateTime>, and an undefined C<expire_at> stays
undefined.

=cut

subtest 'fields' => sub {
	my $bypass = $class->new( { %full } );
	is $bypass->reason, 'will_fix_later', 'reason';
	is $bypass->token_type, 'mailchimp_api_key', 'token_type';
	isa_ok $bypass->expire_at, 'Ghojo::Type::Value::DateTime', 'expire_at';
	is $bypass->expire_at->moment, '2020-11-06T18:18:30Z', 'expire_at keeps the moment';

	my $forever = $class->new( { %full, expire_at => undef } );
	ok ! defined $forever->expire_at, 'undefined expire_at stays undefined';
	};

=item * unknown keys

A key that is not a bypass field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $bypass = $class->new( { reason => 'used_in_tests', bogus => 1 } );
	is_deeply [ keys $bypass->%* ], [ 'reason' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::SecretScanningPushProtectionBypass>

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
