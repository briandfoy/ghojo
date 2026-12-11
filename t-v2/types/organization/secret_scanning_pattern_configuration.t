#!perl

=encoding utf8

=head1 NAME

secret_scanning_pattern_configuration.t - test Ghojo::Type::Organization::SecretScanningPatternConfiguration

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Organization::SecretScanningPatternConfiguration>, which
holds an organization's push protection settings for secret scanning
patterns.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::SecretScanningPatternConfiguration';

my %updated = (
	pattern_config_version => '0ujsswThIGTUYm2K8FjOOfXtY1K',
	);

my %listed = (
	%updated,
	provider_pattern_overrides => [
		{
		token_type             => 'GITHUB_PERSONAL_ACCESS_TOKEN',
		slug                   => 'github_personal_access_token_legacy_v2',
		display_name           => 'GitHub Personal Access Token (Legacy v2)',
		alert_total            => 15,
		alert_total_percentage => 36,
		false_positives        => 2,
		false_positive_rate    => 13,
		bypass_rate            => 13,
		default_setting        => 'enabled',
		setting                => 'enabled',
		enterprise_setting     => 'enabled',
		},
		],
	custom_pattern_overrides => [
		{
		token_type             => 'cp_2',
		custom_pattern_version => '0ujsswThIGTUYm2K8FjOOfXtY1K',
		slug                   => 'custom-api-key',
		display_name           => 'Custom API Key',
		alert_total            => 15,
		alert_total_percentage => 36,
		false_positives        => 3,
		false_positive_rate    => 20,
		bypass_rate            => 20,
		default_setting        => 'disabled',
		setting                => 'enabled',
		},
		],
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

The object keeps every field it is given, as a listed configuration and
as an update response, and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ listed => \%listed ], [ updated => \%updated ] ) {
		my( $name, $hash ) = $shape->@*;
		my $config = $class->new( { $hash->%* } );
		isa_ok $config, $class, $name;
		is_deeply [ sort keys $config->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and an update response
has only the version.

=cut

subtest 'fields' => sub {
	my $listed = $class->new( { %listed } );
	is $listed->pattern_config_version, '0ujsswThIGTUYm2K8FjOOfXtY1K', 'pattern_config_version';

	my $provider = $listed->provider_pattern_overrides;
	is ref $provider, 'ARRAY', 'provider_pattern_overrides is an array';
	is scalar $provider->@*, 1, 'one provider pattern';
	is $provider->[0]{token_type}, 'GITHUB_PERSONAL_ACCESS_TOKEN', 'provider token_type';
	is $provider->[0]{enterprise_setting}, 'enabled', 'provider enterprise_setting';

	my $custom = $listed->custom_pattern_overrides;
	is ref $custom, 'ARRAY', 'custom_pattern_overrides is an array';
	is scalar $custom->@*, 1, 'one custom pattern';
	is $custom->[0]{token_type}, 'cp_2', 'custom token_type';
	is $custom->[0]{custom_pattern_version}, '0ujsswThIGTUYm2K8FjOOfXtY1K', 'custom custom_pattern_version';
	is $custom->[0]{default_setting}, 'disabled', 'custom default_setting';

	my $updated = $class->new( { %updated } );
	is $updated->pattern_config_version, '0ujsswThIGTUYm2K8FjOOfXtY1K', 'updated pattern_config_version';
	ok ! defined $updated->provider_pattern_overrides, 'updated has no provider_pattern_overrides';
	ok ! defined $updated->custom_pattern_overrides, 'updated has no custom_pattern_overrides';

	my $no_version = $class->new( { pattern_config_version => undef } );
	ok ! defined $no_version->pattern_config_version, 'undefined pattern_config_version stays undefined';
	};

=item * unknown keys

A key that is not a pattern configuration field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $config = $class->new( { pattern_config_version => 'abc', bogus => 1 } );
	is_deeply [ keys $config->%* ], [ 'pattern_config_version' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::SecretScanningPatternConfiguration>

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
