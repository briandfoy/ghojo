#!perl

=encoding utf8

=head1 NAME

meta.t - test Ghojo::Type::Meta

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Meta>, which holds GitHub's meta
information.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Meta';

my %meta = (
	verifiable_password_authentication => true,
	ssh_key_fingerprints => {
		SHA256_RSA     => 'uNiVztksCsDhcc0u9e8BujQXVUpKZIDTMczCvj3tD2s',
		SHA256_ECDSA   => 'p2QAMXNIC1TJYWeIOttrVc98/R1BUFWu3/LiyKgUfQM',
		SHA256_ED25519 => '+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU',
		},
	ssh_keys            => [ 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl' ],
	hooks               => [ '192.30.252.0/22' ],
	web                 => [ '192.30.252.0/22', '185.199.108.0/22' ],
	api                 => [ '192.30.252.0/22' ],
	git                 => [ '192.30.252.0/22' ],
	github_enterprise_importer => [ '192.30.252.0/22' ],
	packages            => [ '140.82.121.33/32' ],
	pages               => [ '185.199.108.0/22' ],
	importer            => [ '52.23.85.212/32' ],
	actions             => [ '4.148.0.0/16' ],
	actions_macos       => [ '13.105.117.0/31' ],
	codespaces          => [ '20.42.11.16/28' ],
	dependabot          => [ '192.168.7.0/24' ],
	copilot             => [ '192.168.8.0/24' ],
	commit_signing_keys => [ 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' ],
	shared_ingress      => [ '192.0.2.1/32' ],
	domains             => {
		website    => [ 'github.com', '*.github.com' ],
		codespaces => [ '*.github.dev' ],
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

The object keeps every meta field it is given, and has no fields when it
is given nothing.

=cut

subtest 'new' => sub {
	my $meta = $class->new( { %meta } );
	isa_ok $meta, $class;
	is_deeply [ sort keys $meta->%* ], [ sort keys %meta ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $meta = $class->new( { %meta } );
	foreach my $field ( sort keys %meta ) {
		is_deeply $meta->$field(), $meta{$field}, "$field";
		}

	ok $meta->verifiable_password_authentication, 'verifiable_password_authentication is true';
	is $meta->hooks->[0], '192.30.252.0/22', 'first hooks range';
	is $meta->domains->{website}[0], 'github.com', 'first website domain';
	is $meta->ssh_key_fingerprints->{SHA256_RSA}, 'uNiVztksCsDhcc0u9e8BujQXVUpKZIDTMczCvj3tD2s', 'RSA fingerprint';
	};

=item * unknown keys

A key that is not a meta field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $meta = $class->new( { hooks => [], bogus => 1 } );
	is_deeply [ keys $meta->%* ], [ 'hooks' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Meta>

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
