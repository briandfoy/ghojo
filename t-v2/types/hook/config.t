#!perl

=encoding utf8

=head1 NAME

config.t - test Ghojo::Type::Hook::Config

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Hook::Config>, which holds the
configuration of a webhook.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Hook::Config';

my %config = (
	url          => 'https://example.com/webhook',
	content_type => 'json',
	secret       => '********',
	insecure_ssl => '0',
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
	my $hook_config = $class->new( { %config } );
	isa_ok $hook_config, $class;
	is_deeply [ sort keys $hook_config->%* ], [ sort keys %config ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and C<insecure_ssl> may
be a number as well as a string.

=cut

subtest 'fields' => sub {
	my $hook_config = $class->new( { %config } );
	is $hook_config->url, 'https://example.com/webhook', 'url';
	is $hook_config->content_type, 'json', 'content_type';
	is $hook_config->secret, '********', 'secret';
	is $hook_config->insecure_ssl, '0', 'insecure_ssl';

	my $numeric = $class->new( { insecure_ssl => 1 } );
	is $numeric->insecure_ssl, 1, 'insecure_ssl as a number';

	my $no_secret = $class->new( { url => 'https://example.com/webhook' } );
	ok ! defined $no_secret->secret, 'missing secret is undefined';
	};

=item * unknown keys

A key that is not a webhook configuration field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $hook_config = $class->new( { url => 'https://example.com/webhook', bogus => 1 } );
	is_deeply [ keys $hook_config->%* ], [ 'url' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Hook::Config>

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
