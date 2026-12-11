#!perl

=encoding utf8

=head1 NAME

ai_scan_org_settings.t - test Ghojo::Type::CodeScanning::AiScanOrgSettings

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CodeScanning::AiScanOrgSettings>,
which holds an organization's AI Scan setting.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CodeScanning::AiScanOrgSettings';

my %settings = (
	pr_scan         => 'enabled',
	repository_scan => 'disabled',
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
	my $setting = $class->new( { %settings } );
	isa_ok $setting, $class;
	is_deeply [ sort keys $setting->%* ], [ qw(pr_scan repository_scan) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<pr_scan>, C<new> warns and returns
nothing. Without only C<repository_scan>, it makes an object.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <pr_scan>/, 'warning names pr_scan';

	@warnings = ();
	my $missing = $class->new( { repository_scan => 'enabled' } );
	ok ! defined $missing, 'missing pr_scan returns nothing';
	is scalar @warnings, 1, 'missing pr_scan warns once';
	like $warnings[0], qr/\QGhojo::Type::CodeScanning::AiScanOrgSettings\E/, 'warning names the class';

	@warnings = ();
	my $only_pr = $class->new( { pr_scan => 'disabled' } );
	isa_ok $only_pr, $class, 'only pr_scan';
	is scalar @warnings, 0, 'only pr_scan does not warn';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $setting = $class->new( { %settings } );
	is $setting->pr_scan, 'enabled', 'pr_scan';
	is $setting->repository_scan, 'disabled', 'repository_scan';

	my $only_pr = $class->new( { pr_scan => 'disabled' } );
	is $only_pr->pr_scan, 'disabled', 'pr_scan alone';
	ok ! defined $only_pr->repository_scan, 'repository_scan not sent is undef';
	};

=item * unknown keys

A key that is not an AI Scan setting field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $setting = $class->new( { pr_scan => 'enabled', bogus => 1 } );
	is_deeply [ keys $setting->%* ], [ 'pr_scan' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CodeScanning::AiScanOrgSettings>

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
