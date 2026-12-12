#!perl

=encoding utf8

=head1 NAME

health_check.t - test Ghojo::Type::Repository::Pages::HealthCheck

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Pages::HealthCheck>,
which holds a DNS health check for a GitHub Pages site.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Pages::HealthCheck';

my %domain = (
	host                                 => 'example.com',
	uri                                  => 'http://example.com/',
	nameservers                          => 'default',
	dns_resolves                         => true,
	is_proxied                           => false,
	is_cloudflare_ip                     => false,
	is_fastly_ip                         => false,
	is_old_ip_address                    => false,
	is_a_record                          => true,
	has_cname_record                     => false,
	has_mx_records_present               => false,
	is_valid_domain                      => true,
	is_apex_domain                       => true,
	should_be_a_record                   => true,
	is_cname_to_github_user_domain       => false,
	is_cname_to_pages_dot_github_dot_com => false,
	is_cname_to_fastly                   => false,
	is_pointed_to_github_pages_ip        => true,
	is_non_github_pages_ip_present       => false,
	is_pages_domain                      => false,
	is_served_by_pages                   => true,
	is_valid                             => true,
	reason                               => undef,
	responds_to_https                    => true,
	enforces_https                       => true,
	https_error                          => undef,
	is_https_eligible                    => true,
	caa_error                            => undef,
	);

my %full = (
	domain     => { %domain },
	alt_domain => { %domain, host => 'www.example.com', uri => 'http://www.example.com/', is_apex_domain => false },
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
given nothing, as GitHub sends while it is still checking.

=cut

subtest 'new' => sub {
	my $check = $class->new( { %full } );
	isa_ok $check, $class;
	is_deeply [ sort keys $check->%* ], [ sort keys %full ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';

	my $pending = $class->new( {} );
	isa_ok $pending, $class, 'with an empty object';
	};

=item * fields

Each field is a method that returns its value as a plain hash, and
C<alt_domain> may be undefined.

=cut

subtest 'fields' => sub {
	my $check = $class->new( { %full } );
	is ref $check->domain, 'HASH', 'domain is a plain hash';
	is $check->domain->{host}, 'example.com', 'domain host';
	ok $check->domain->{is_valid}, 'domain is_valid';
	ok ! defined $check->domain->{reason}, 'domain reason is undefined';
	is ref $check->alt_domain, 'HASH', 'alt_domain is a plain hash';
	is $check->alt_domain->{host}, 'www.example.com', 'alt_domain host';
	ok ! $check->alt_domain->{is_apex_domain}, 'alt_domain is_apex_domain';

	my $no_alt = $class->new( { domain => { %domain }, alt_domain => undef } );
	ok ! defined $no_alt->alt_domain, 'undefined alt_domain stays undefined';
	};

=item * unknown keys

A key that is not a health check field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $check = $class->new( { domain => { %domain }, bogus => 1 } );
	is_deeply [ keys $check->%* ], [ 'domain' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Pages::HealthCheck>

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
